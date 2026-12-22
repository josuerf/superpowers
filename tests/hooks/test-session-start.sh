#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
HOOK_UNDER_TEST="$REPO_ROOT/hooks/session-start"
WRAPPER_UNDER_TEST="$REPO_ROOT/hooks/run-hook.cmd"

FAILURES=0
TEST_ROOT="$(mktemp -d)"

cleanup() {
    rm -rf "$TEST_ROOT"
}
trap cleanup EXIT

pass() {
    echo "  [PASS] $1"
}

fail() {
    echo "  [FAIL] $1"
    FAILURES=$((FAILURES + 1))
}

make_home() {
    local name="$1"
    local home="$TEST_ROOT/$name/home"
    mkdir -p "$home"
    printf '%s\n' "$home"
}

assert_command_output() {
    local description="$1"
    local shape="$2"
    local contains="$3"
    local not_contains="$4"
    local home="$5"
    shift 5

    local output
    if ! output="$(env -i PATH="${PATH:-}" HOME="$home" "$@" 2>&1)"; then
        fail "$description"
        echo "    hook exited non-zero"
        echo "$output" | sed 's/^/      /'
        return
    fi

    if printf '%s' "$output" | \
        EXPECT_SHAPE="$shape" \
        EXPECT_CONTAINS="$contains" \
        EXPECT_NOT_CONTAINS="$not_contains" \
        node -e '
const fs = require("fs");

const input = fs.readFileSync(0, "utf8");
let payload;
try {
  payload = JSON.parse(input);
} catch (error) {
  console.error(`invalid JSON: ${error.message}`);
  process.exit(1);
}

function hasOwn(object, key) {
  return Object.prototype.hasOwnProperty.call(object, key);
}

function fail(message) {
  console.error(message);
  process.exit(1);
}

const shape = process.env.EXPECT_SHAPE;
let context;

if (shape === "nested") {
  if (!hasOwn(payload, "hookSpecificOutput")) {
    fail("missing hookSpecificOutput");
  }
  if (hasOwn(payload, "additional_context") || hasOwn(payload, "additionalContext")) {
    fail("nested output also included a top-level context field");
  }
  const hookOutput = payload.hookSpecificOutput;
  if (!hookOutput || typeof hookOutput !== "object" || Array.isArray(hookOutput)) {
    fail("hookSpecificOutput is not an object");
  }
  if (hookOutput.hookEventName !== "SessionStart") {
    fail(`unexpected hookEventName: ${hookOutput.hookEventName}`);
  }
  context = hookOutput.additionalContext;
} else if (shape === "cursor") {
  if (hasOwn(payload, "hookSpecificOutput")) {
    fail("cursor output included hookSpecificOutput");
  }
  if (!hasOwn(payload, "additional_context")) {
    fail("cursor output missing additional_context");
  }
  if (hasOwn(payload, "additionalContext")) {
    fail("cursor output included additionalContext");
  }
  context = payload.additional_context;
} else if (shape === "sdk") {
  if (hasOwn(payload, "hookSpecificOutput")) {
    fail("sdk output included hookSpecificOutput");
  }
  if (!hasOwn(payload, "additionalContext")) {
    fail("sdk output missing additionalContext");
  }
  if (hasOwn(payload, "additional_context")) {
    fail("sdk output included additional_context");
  }
  context = payload.additionalContext;
} else {
  fail(`unknown expected shape: ${shape}`);
}

if (typeof context !== "string" || context.trim() === "") {
  fail("injected context was empty");
}

const expectedText = process.env.EXPECT_CONTAINS || "";
if (expectedText && !context.includes(expectedText)) {
  fail(`context did not contain expected text: ${expectedText}`);
}

const forbiddenTexts = (process.env.EXPECT_NOT_CONTAINS || "")
  .split("\u001f")
  .filter(Boolean);
for (const forbiddenText of forbiddenTexts) {
  if (context.includes(forbiddenText)) {
    fail(`context contained forbidden text: ${forbiddenText}`);
  }
}
'; then
        pass "$description"
    else
        fail "$description"
        echo "    output:"
        echo "$output" | sed 's/^/      /'
    fi
}

echo "SessionStart hook output tests"

# Registration shape: the hook must declare shell:"bash" so Claude Code on
# Windows dispatches via Git Bash (or fails with an actionable error) instead
# of PowerShell/cmd.exe, whose parsers break on the quoted command string
# (PowerShell ParserError; cmd.exe quote-stripping on paths with metacharacters).
# This fork invokes the polyglot's bash path directly instead of going through
# the run-hook.cmd wrapper: the command must lead with the bareword `bash` (so
# pre-2.1.81 clients that ignore `shell` still parse it) and quote the script
# path (so profile dirs with spaces or metacharacters survive).
if node -e '
const hooks = JSON.parse(require("fs").readFileSync(process.argv[1], "utf8"));
const entry = hooks.hooks.SessionStart[0].hooks[0];
if (entry.shell !== "bash") {
  console.error(`SessionStart hook shell is ${JSON.stringify(entry.shell)}, expected "bash"`);
  process.exit(1);
}
if (!/^bash "\$\{CLAUDE_PLUGIN_ROOT\}\/hooks\/session-start"$/.test(entry.command)) {
  console.error(`unexpected SessionStart command shape: ${entry.command}`);
  process.exit(1);
}
' "$REPO_ROOT/hooks/hooks.json"; then
    pass "hooks.json registers SessionStart with shell:bash dispatch"
else
    fail "hooks.json registers SessionStart with shell:bash dispatch"
fi

claude_home="$(make_home claude-code)"
assert_command_output \
    "Claude Code emits nested SessionStart additionalContext" \
    "nested" \
    "" \
    "" \
    "$claude_home" \
    CLAUDE_PLUGIN_ROOT="$REPO_ROOT" \
    bash "$HOOK_UNDER_TEST"

wrapper_home="$(make_home run-hook-wrapper)"
assert_command_output \
    "run-hook.cmd wrapper dispatches to the named session-start script" \
    "nested" \
    "" \
    "" \
    "$wrapper_home" \
    CLAUDE_PLUGIN_ROOT="$REPO_ROOT" \
    bash "$WRAPPER_UNDER_TEST" session-start

zero_arg_out="$TEST_ROOT/zero-arg.out"
zero_arg_rc=0
bash "$WRAPPER_UNDER_TEST" >"$zero_arg_out" 2>&1 || zero_arg_rc=$?
if [[ "$zero_arg_rc" -eq 0 && ! -s "$zero_arg_out" ]]; then
    pass "zero-arg run-hook.cmd exits 0 with empty stdout/stderr"
else
    fail "zero-arg run-hook.cmd exits 0 with empty stdout/stderr (rc=$zero_arg_rc)"
fi

# Heredocs deadlock bash >= 5.1 on macOS under pipe pressure (#571), so
# neither the wrapper nor the hook may contain one outside a comment line
# (# or REM). The operator is split so this file does not match itself.
heredoc_op='<''<'
for hook_file in "$WRAPPER_UNDER_TEST" "$HOOK_UNDER_TEST"; do
    if grep -q -- "$heredoc_op" <(grep -v -E '^[[:space:]]*(#|REM([[:space:]]|$))' "$hook_file"); then
        fail "${hook_file##*/} contains no heredoc"
    else
        pass "${hook_file##*/} contains no heredoc"
    fi
done

cursor_home="$(make_home cursor)"
assert_command_output \
    "Cursor emits top-level additional_context only" \
    "cursor" \
    "" \
    "" \
    "$cursor_home" \
    CURSOR_PLUGIN_ROOT="$REPO_ROOT" \
    CLAUDE_PLUGIN_ROOT="$REPO_ROOT" \
    bash "$HOOK_UNDER_TEST"

copilot_home="$(make_home copilot-cli)"
assert_command_output \
    "Copilot CLI emits top-level additionalContext only" \
    "sdk" \
    "" \
    "" \
    "$copilot_home" \
    COPILOT_CLI=1 \
    CLAUDE_PLUGIN_ROOT="$REPO_ROOT" \
    bash "$HOOK_UNDER_TEST"

legacy_home="$(make_home legacy-warning-removed)"
mkdir -p "$legacy_home/.config/superpowers/skills"
assert_command_output \
    "SessionStart omits obsolete legacy custom-skill warning" \
    "nested" \
    "" \
    "Superpowers now uses"$'\037'"~/.config/superpowers/skills"$'\037'"~/.claude/skills"$'\037'"legacy" \
    "$legacy_home" \
    CLAUDE_PLUGIN_ROOT="$REPO_ROOT" \
    bash "$HOOK_UNDER_TEST"

# Regression for #2310: Claude Code can spawn SessionStart:startup hooks with
# a broken/empty PATH (anthropics/claude-code#43127). session-start and
# run-hook.cmd's Unix half both shell out to external binaries (dirname, cat)
# that an empty PATH cannot resolve, even though bash itself was invoked by
# absolute path. Every call here should use bash's own builtins/redirection
# instead, so an empty PATH must not change the result.
bash_bin="$(command -v bash)"

broken_path_home="$(make_home broken-path)"
assert_command_output \
    "session-start with empty PATH still emits nested additionalContext" \
    "nested" \
    "" \
    "" \
    "$broken_path_home" \
    PATH="" \
    CLAUDE_PLUGIN_ROOT="$REPO_ROOT" \
    "$bash_bin" "$HOOK_UNDER_TEST"

broken_path_wrapper_home="$(make_home broken-path-wrapper)"
assert_command_output \
    "run-hook.cmd with empty PATH still dispatches session-start" \
    "nested" \
    "" \
    "" \
    "$broken_path_wrapper_home" \
    PATH="" \
    CLAUDE_PLUGIN_ROOT="$REPO_ROOT" \
    "$bash_bin" "$WRAPPER_UNDER_TEST" session-start

# [fork] The fork's hook is bash-only. On a system with no bash (#2503),
# run-hook.cmd falls back to zsh or sh; the hook must then exit 0 and print
# nothing, instead of a syntax error at every session start.
posix_sh=""
for candidate in dash ash sh; do
    if cand_bin="$(command -v "$candidate" 2>/dev/null)" \
        && [[ -z "$(env -i "$cand_bin" -c 'echo "${BASH_VERSION:-}${ZSH_VERSION:-}"' 2>/dev/null)" ]]; then
        posix_sh="$cand_bin"
        break
    fi
done
zsh_bin="$(command -v zsh || true)"
if [[ -z "$posix_sh$zsh_bin" ]]; then
    echo "  [SKIP] session-start without bash: no zsh or POSIX sh found"
fi
for other_sh in ${posix_sh:+"$posix_sh"} ${zsh_bin:+"$zsh_bin"}; do
    other_rc=0
    other_out="$(env -i PATH="" HOME="$(make_home "no-bash-${other_sh##*/}")" CLAUDE_PLUGIN_ROOT="$REPO_ROOT" \
        "$other_sh" "$HOOK_UNDER_TEST" 2>&1)" || other_rc=$?
    if [[ "$other_rc" -eq 0 && -z "$other_out" ]]; then
        pass "session-start run by ${other_sh##*/} (no bash) exits 0 with no output"
    else
        fail "session-start run by ${other_sh##*/} (no bash) exits 0 with no output (rc=$other_rc)"
        echo "$other_out" | sed 's/^/      /'
    fi
done

# Adversarial escaping test (backslashes, quotes, tabs, globs, CRLF).
# [fork] The fork's hook drops CR, so the comparison ignores it.
tricky_root="$TEST_ROOT/tricky-plugin"
mkdir -p "$tricky_root/hooks" "$tricky_root/skills/using-superpowers"
cp "$HOOK_UNDER_TEST" "$tricky_root/hooks/session-start"
printf 'Line1: C:\\Users\\new\\tab"quote\\*?[foo]\\bar\r\nLine2:\twith\ttabs and ""quotes""\n\n' > "$tricky_root/skills/using-superpowers/SKILL.md"
for tricky_sh in "$BASH"; do
    tricky_rc=0
    tricky_json="$(env -i PATH="" HOME="$(make_home "tricky-${tricky_sh##*/}")" CLAUDE_PLUGIN_ROOT="$tricky_root" \
        "$tricky_sh" "$tricky_root/hooks/session-start")" || tricky_rc=$?
    if [[ "$tricky_rc" -eq 0 ]] && node -e '
        const fs = require("fs");
        const raw = fs.readFileSync(process.argv[1], "utf8").replace(/\r/g, "").replace(/\n+$/, "");
        const parsed = JSON.parse(process.argv[2]);
        const ctx = parsed && parsed.hookSpecificOutput && parsed.hookSpecificOutput.additionalContext;
        if (!ctx || !ctx.includes(raw)) {
            console.error("tricky roundtrip mismatch");
            process.exit(1);
        }
    ' "$tricky_root/skills/using-superpowers/SKILL.md" "$tricky_json"; then
        pass "${tricky_sh##*/} round-trips backslashes, quotes, tabs, globs, and CRLF in JSON"
    else
        fail "${tricky_sh##*/} round-trips backslashes, quotes, tabs, globs, and CRLF in JSON (rc=$tricky_rc)"
    fi
done

# Run by bare filename from inside hooks/ ($0 has no slash), the plugin root
# must still resolve.
bare_name_home="$(make_home bare-name)"
assert_command_output \
    "session-start run by bare filename from hooks/ still emits nested additionalContext" \
    "nested" \
    "" \
    "" \
    "$bare_name_home" \
    CLAUDE_PLUGIN_ROOT="$REPO_ROOT" \
    "$bash_bin" -c 'cd "$1" && exec "$2" session-start' _ "$REPO_ROOT/hooks" "$bash_bin"

bare_name_wrapper_home="$(make_home bare-name-wrapper)"
assert_command_output \
    "run-hook.cmd run by bare filename from hooks/ still dispatches session-start" \
    "nested" \
    "" \
    "" \
    "$bare_name_wrapper_home" \
    CLAUDE_PLUGIN_ROOT="$REPO_ROOT" \
    "$bash_bin" -c 'cd "$1" && exec "$2" run-hook.cmd session-start' _ "$REPO_ROOT/hooks" "$bash_bin"

# run-hook.cmd's Windows half starts bash with a backslash path
# (C:\...\hooks\session-start), so $0 can use \ as its separator. The skill
# must still be found. On Windows use the real Windows path; elsewhere build
# a plugin root whose hook is reached through a name containing a backslash.
backslash_home="$(make_home backslash)"
if command -v cygpath >/dev/null 2>&1; then
    backslash_cwd="$REPO_ROOT"
    backslash_hook="$(cygpath -w "$HOOK_UNDER_TEST")"
else
    backslash_cwd="$TEST_ROOT/backslash/root"
    mkdir -p "$backslash_cwd"
    ln -s "$REPO_ROOT/hooks" "$backslash_cwd/hooks"
    ln -s "$REPO_ROOT/skills" "$backslash_cwd/skills"
    ln -s "$REPO_ROOT/hooks/session-start" "$backslash_cwd/hooks\\session-start"
    backslash_hook='hooks\session-start'
fi
assert_command_output \
    "session-start reached through a backslash path still reads the skill" \
    "nested" \
    "" \
    "Error reading using-superpowers skill" \
    "$backslash_home" \
    CLAUDE_PLUGIN_ROOT="$REPO_ROOT" \
    "$bash_bin" -c 'cd "$1" && exec "$2" "$3"' _ "$backslash_cwd" "$bash_bin" "$backslash_hook"

# EPIPE on Windows + Git Bash (#1612): the harness can close the hook's stdout
# before the JSON is written. The hook must still exit 0 with nothing on
# stderr, directly and through run-hook.cmd. The reader (:) exits without
# reading, so the write usually lands on a closed pipe.
assert_closed_stdout() {
    local description="$1"
    shift
    local err_file="$TEST_ROOT/closed-stdout.err"
    local status
    set +e
    env -i PATH="${PATH:-}" HOME="$TEST_ROOT" CLAUDE_PLUGIN_ROOT="$REPO_ROOT" "$@" 2>"$err_file" | :
    status="${PIPESTATUS[0]}"
    set -e
    if [[ "$status" -eq 0 && ! -s "$err_file" ]]; then
        pass "$description"
    else
        fail "$description"
        echo "    exit $status, stderr:"
        sed 's/^/      /' "$err_file"
    fi
}

for _ in 1 2 3; do
    assert_closed_stdout \
        "session-start exits 0 silently when stdout is closed early" \
        "$bash_bin" "$HOOK_UNDER_TEST"
    assert_closed_stdout \
        "run-hook.cmd exits 0 silently when stdout is closed early" \
        "$bash_bin" "$WRAPPER_UNDER_TEST" session-start
done

# Each fork costs tens of milliseconds under Git Bash on Windows, and this hook
# runs on every startup, /clear and compaction (#2081). Neither the hook nor
# the wrapper may start a child process. Counted with Linux strace (Git for
# Windows ships an unrelated strace.exe with other options).
if [[ "$(uname -s)" == Linux ]] && command -v strace >/dev/null 2>&1; then
    fork_log="$TEST_ROOT/forks.log"
    for target in "$HOOK_UNDER_TEST" "$WRAPPER_UNDER_TEST session-start"; do
        # shellcheck disable=SC2086 # split the wrapper's argument off its path
        env -i PATH="${PATH:-}" HOME="$TEST_ROOT" CLAUDE_PLUGIN_ROOT="$REPO_ROOT" \
            strace -f -qq -e trace=fork,vfork,clone,clone3 -o "$fork_log" \
            "$bash_bin" $target > /dev/null
        forks="$(grep -c -E '(fork|clone3?)\(' "$fork_log" || true)"
        if [[ "$forks" -eq 0 ]]; then
            pass "${target##*/} starts no child processes"
        else
            fail "${target##*/} starts no child processes ($forks started)"
        fi
    done
else
    echo "  [SKIP] child-process count: needs Linux strace"
fi

# known-issues/ layout: the root known-issues.md is injected whole up to 8 KB
ki_home="$(make_home ki)"
ki_cwd="$TEST_ROOT/ki/work"
mkdir -p "$ki_cwd/known-issues/api"
{ echo "# Indice raiz"; for i in 1 2 3 4 5 6 7 8; do printf '## Secao %s\nlinha\n' "$i"; done; } > "$ki_cwd/known-issues.md"
ki_out="$(cd "$ki_cwd" && env -i PATH="${PATH:-}" HOME="$ki_home" CLAUDE_PLUGIN_ROOT="$REPO_ROOT" bash "$HOOK_UNDER_TEST" 2>&1 || true)"
if printf '%s' "$ki_out" | grep -q 'Secao 1' && printf '%s' "$ki_out" | grep -q 'Secao 8'; then
    pass "session-start injects the whole root index when known-issues/ exists"
else
    fail "session-start injects the whole root index when known-issues/ exists"
fi
{ echo "# Indice raiz"; head -c 20000 /dev/zero | tr '\0' 'x'; echo; echo FIM-DO-ARQUIVO; } > "$ki_cwd/known-issues.md"
ki_out="$(cd "$ki_cwd" && env -i PATH="${PATH:-}" HOME="$ki_home" CLAUDE_PLUGIN_ROOT="$REPO_ROOT" bash "$HOOK_UNDER_TEST" 2>&1 || true)"
if ! printf '%s' "$ki_out" | grep -q 'FIM-DO-ARQUIVO' && printf '%s' "$ki_out" | grep -q '8 KB'; then
    pass "session-start cuts a root index above 8 KB and warns"
else
    fail "session-start cuts a root index above 8 KB and warns"
fi
ki_nl="$(printf '%s' "$ki_out" | grep -o '\\n' | wc -l)"
if [ "$ki_nl" -gt 50 ]; then
    pass "session-start keeps the line breaks of using-superpowers ($ki_nl)"
else
    fail "session-start keeps the line breaks of using-superpowers ($ki_nl)"
fi
rm -rf "$ki_cwd/known-issues"
printf '## Aberta 1\ncorpo\n' > "$ki_cwd/known-issues.md"
ki_out="$(cd "$ki_cwd" && env -i PATH="${PATH:-}" HOME="$ki_home" CLAUDE_PLUGIN_ROOT="$REPO_ROOT" bash "$HOOK_UNDER_TEST" 2>&1 || true)"
if printf '%s' "$ki_out" | grep -q 'Aberta 1'; then
    pass "session-start keeps the old behaviour without known-issues/"
else
    fail "session-start keeps the old behaviour without known-issues/"
fi

if [[ "$FAILURES" -gt 0 ]]; then
    echo "STATUS: FAILED ($FAILURES failure(s))"
    exit 1
fi

echo "STATUS: PASSED"
