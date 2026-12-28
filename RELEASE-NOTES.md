# Superpowers Optimized Release Notes

## v7.2.0 (2026-12-24)

Security is now somebody's job. Until this version the red team and the
carrasco both said the OWASP pass was "a separate gate", and in the plan flow
that gate did not exist: a feature built with a plan shipped four routes that
trusted the tenant sent in the header.

- **Red team:** new category 9, Security. It attacks ownership, fail-open
  authorization, injection, exposure, protections usable against others, and
  incomplete fixes.
- **Carrasco:** security is in its domain. It names the line that refuses a
  record the user does not own, or reports its absence as Critical/High.
- **Plans:** any new or changed endpoint, query, or lookup by id is a data
  access boundary, so the task carries the `security` flag. The red team also
  runs when the diff has one of those and the plan said `none`.

## v7.1.0 (2026-12-22)

Sync with upstream `obra/superpowers` v7.0.2 and v7.1.0 (their notes are
further down). Only what improves the fork came in; the list of what stayed
out is at the end.

### Safer git

- **Both plan executors branch before the first edit.** On `main` or
  `master`, "execute the plan" is not consent to commit there. The fork
  extends the rule to shared and deploy branches (`develop`, `homolog`,
  `test`, or the ones the project's harness names).
- **`finishing-a-development-branch` never deletes files that were never
  committed.** It lists them and asks; no answer means the worktree stays.
  Unfinished plan workspaces and brainstorm sessions count too.
- **`using-git-worktrees`** checks that a new worktree contains your local
  commits, checks the ignore rule of the directory you chose, and no longer
  overwrites `PATH` in Zsh.

### SDD and executing-plans scripts

- **`task-brief` keeps the fork's batches and context envelope and gains
  upstream's robustness:** task IDs like `6b`, `A1` and `2.1`, a refusal when
  an unclosed fence hides later tasks, a hint when the headings are not in
  English ("## Tarefa 1"), a last task that stops at the plan's closing
  sections, and an atomic write that leaves an existing brief intact when a
  task is missing. One `awk` reads the whole batch instead of one per task.
- The helpers act on the repository of the current directory, take `-C DIR`,
  stop outside a repository, print paths PowerShell can open, survive a
  deleted plan, and no longer collide when two plans share a file name.
- The plan's closing checks run before the final review, and deferred minors
  reach the final message and the pull request.

### Brainstorming

- **Fewer questions.** It asks only when the answer changes what gets built,
  reads the why from the request when it is plain, and can propose the whole
  design in its first reply.
- **A fix that fits in one message is approved right there,** with no design
  doc and no plan. The Quality Gates still run, and a change to a query
  filter, native query, calculation or regulatory export carries the
  envelope in that message.
- **The fork's visual check still decides.** When the work has a visual
  surface, the look is not approved in prose: the next message is the
  companion offer. Upstream moved to text sketches there; the fork uses them
  only when the offer was declined.
- The instructions for writing the design doc moved to
  `references/written-design.md`, so SKILL.md stays under 20,000 bytes.
- The visual companion accepts the keyboard, stacks card mockups vertically,
  accepts a relative `--project-dir`, and reports a flag with no value.

### Hooks

- `session-start` escapes its content without forking and prints without a
  pipe through `cat`: nine or more fewer processes on every start, `/clear` and
  compaction, which cost tens of milliseconds each under Git Bash.

- Without bash (only `sh` or `zsh`), `session-start` leaves quietly instead of
  printing a syntax error on every start.

### Fixed in the fork

- **A brief no longer carries the whole plan.** The context envelope read
  "## Review Focus" up to the next `##`, so in a plan with no Phase headings
  every brief included the text of all the tasks. A section now also ends at
  the first Task or Phase heading.

### Also from upstream

- `.gitattributes` gives LF to every text file, extensionless scripts
  included. OpenCode, Hermes, Pi, Kimi, Muse and Codex fixes. Transcript text
  is evidence, not instructions, in `diagnosing-superpowers`, and its drafts
  are scrubbed. Pressure-test scenarios left `skills/` for `tests/`.

### Left out on purpose

- The `run-hook.cmd` form of the SessionStart command and its `powershell`
  key: the fork calls `bash` directly, which PowerShell also parses.
- The POSIX `sh` rewrite of `session-start`: the fork's hook needs bash.
- The plan header inside the brief: the context envelope already carries it.
- Upstream's README, plan template, per-task dispatch and five-round loop.

## v7.0.3 (2026-11-13)

Known issues by repository (IAF-2495). A workspace can now keep its lessons in
a `known-issues/` folder instead of one growing `known-issues.md`.

- **Layout.** `known-issues.md` becomes the root index; the entries live in
  `known-issues/_global/<area>.md` and `known-issues/<repo>/<area>.md`, each
  repo with an `INDICE.md`, and the cold layer is `known-issues/_arquivo.md`.
- **Session start** (Claude Code hook and Codex adapter): with the folder
  present, the whole root `known-issues.md` is injected, up to 8 KB (above
  that it is cut with a warning). Without the folder nothing changes: the
  5 latest open sections, as before.
- **Recall** (`skill-activator.js`): walks `known-issues/**/*.md` (not
  `INDICE.md`, not `_arquivo.md`), splits entries by `### `, ranks the folder
  of the repo the prompt names or the `projects/<repo>` of the working
  directory first, and returns at most 2. The cold recall reads
  `known-issues/_arquivo.md`. The old `known-issues.md` sections,
  `known-issues-archive.md` and `known-issues-by-domain/` keep working.
- **`inject-harness-context.js`** names the `known-issues/` folder and the
  `INDICE.md` of the cited repo (paths only).
- **`error-recovery`** writes into the area file and runs
  `node scripts/known-issues.js indice` when that script exists.
- The content-scan allowlist of the secret guard (hook and OpenCode plugin)
  covers `known-issues/**/*.md` like it covers `known-issues.md`.
- All readers are fail-open: a read error never stops the session.

## v7.0.2 (2026-10-30)

Sync with upstream `obra/superpowers` v7.0.1 (their notes are further
down). The fork already used 7.0.1 for rito mode, so this sync is 7.0.2.

### Brainstorming

- **Upstream's retune, with the fork's blocks on top.** It reads the project
  and whatever you pointed at before its first message, plays a detailed
  request back instead of asking a generic opener, offers to skip the
  questions only when it started on its own, and lays out two or three
  approaches before it writes anything.
- **A small change now gets a short design doc you approve.** Upstream
  measured the doc being skipped without asking in 24 of 24 runs before this
  change. The fork's mini-envelope (invariants and blast radius for query
  filters, native queries and regulatory exports) now goes in that short doc,
  and the Quality Gates still run for every size, the quick task included.
- The fork's "reading the repo and harness is not recon" block became part of
  upstream's Look Before You Ask: harness documents are context to read first.

### Skills that survive compaction

After a compaction, Claude Code re-attaches each skill cut at 20,000
characters (upstream #2481). The fork's `subagent-driven-development` was
56,751 bytes, so everything from batching through the fix loop's
three-round cap, the breaker, waves and the final review was lost after the
first compaction of a long run.

- **`subagent-driven-development`** follows upstream's structure: SKILL.md
  (now 19,854 bytes) keeps the flow and points at `references/` at the step
  that needs each file, to be read from disk every time. The references carry
  the fork's rules, not upstream's: batches, three rounds, findings passed by
  path, red team by `Risk flags`, Review Focus, and committing SDD artifacts.
- **`executing-plans`** drops its Example Workflow, like upstream, and moves
  the final review's code-reviewer path to `references/final-review.md`.
- **`writing-plans`** moves the Execution Handoff to
  `references/execution-handoff.md` and merges its duplicated plan header;
  **`frontend-design`** moves its style, industry, page-structure, token and
  dark-mode tables to `references/`.
- `tests/skill-size/test-skill-size.sh` (upstream) now passes for every skill.
  The skill evals can attach a skill's reference files (`"references"` in the
  case config); the execution-choice suite uses it.

### Also from upstream

- `writing-skills` moves its supporting docs to `references/`.
- `diagnosing-superpowers` asks for a human-written summary before filing,
  and the issue and PR templates ask the same.

## v7.0.1 (2026-10-14)

### Rito mode for brainstorming, writing-plans and subagent-driven-development

- **A tool can now call these skills as one step of its own process.** When
  the request has a line starting with `@@RITO:`, the skill reads `rito.md`
  from its own folder: no questions (each question it would ask becomes an
  assumption item, `SUP-NNN`, in the output), no approval wait, no commit,
  no branch or worktree, and the artifact goes as JSON, in the shape the
  request carries, to the path the request names, with
  `@@ARTEFATO_PATH: <path>` as the last line. The Iguaçu Flow forge is the
  first caller.
- **Without the marker nothing changes.** Each `SKILL.md` gained one
  paragraph below its title and nothing else; the rest of the text is
  untouched, and callers that never send `@@RITO:` never read `rito.md`.
- brainstorming in rito mode always writes the spec (the opt-out branch and
  the HARD-GATE do not apply); writing-plans maps Risk flags to the forge's
  risk names and skips the Execution Handoff; subagent-driven-development
  either implements one task as the implementer (readback without waiting,
  no commit) or reviews one wave (batch review, plus the red team when
  asked) into a findings file, changing nothing else.
- **`SUPERPOWERS_PREPARED_RITO=1` quiets this plugin's hooks** for the
  caller's session: no `.harness.config.json`, `context-snapshot.json` or
  `.gitignore` written in the working directory, and no carrasco gate,
  commit, decision-log or SDD-trailer order at Stop or after a commit. Set
  it only where another tool owns review and commit.
- **New eval suite `modo-rito`** (`run.js --suite rito`): each case runs in
  a temporary git repository and checks what the session wrote and
  committed, both with and without the marker. `rito-test.js` tests the
  checks.

## v7.0.0 (2026-10-11)

Sync with upstream `obra/superpowers` v6.4.2 and v7.0.0 (their notes are
further down); the fork's major version follows upstream's. The two upstream
changes that matter most here are the rebuilt brainstorming and plans that
record decisions instead of code; the fork layers its harness rules on top
of both.

### Visual companion on Windows

- **The server no longer dies on a port Windows reserves.** Hyper-V, WSL,
  and Docker reserve dynamic port ranges; a random port that landed in one
  failed with `EACCES` and the companion exited (2 of 15 starts on a dev
  machine). `EACCES` now counts as a refused port, and a random port is
  drawn again, up to 10 times.
- `server-info` is written before the `server-started` line, through a
  temp file and rename, so nothing reads it half-written.
- The idle clock starts when the server listens, not when the process
  starts: a slow start (antivirus scanning node) no longer eats the window.

### Antigravity

- The fork installs as a native Antigravity plugin: the root `plugin.json`
  and `hooks.json` (hookbridge leftovers nothing read) are gone, and
  `agy plugin validate` (1.3.3) reports `[ok]`.

### Brainstorming

- **Upstream v7 skeleton, fork blocks on top.** The skill now draws out
  intent before it routes: an opt-out line and one open question first,
  open questions before menus, "how it gets made" (which platform, language,
  and library choices the user owns), playback in 200-300 word chunks with
  guesses marked, sizing after understanding, and a **builder check**
  subagent that replaces the spec-document reviewer.
- Kept from the fork, marked `[fork]`: Quality Gates on every size that
  ships code (opting out of the questions never skips them), the
  mini-envelope for query filters and regulatory exports, the failure-mode
  check, the spec path, and the local-vs-Artifact choice.
- **The harness is the default.** Its rules, design system, ADRs,
  conventions, agents, and playbooks win over generic good practice; a
  departure needs a serious good-practice reason and the user's confirmation.
- **Visuals come earlier and cover more.** The written surface check now
  also fires for processes, flows, and structures of three or more parts
  (diagram, mind map), and a "yes" makes the reply to the user's first
  answer the companion offer. Playback chunks that describe a flow get a
  diagram next to them.

### Writing Plans

- **No implementation code in plans.** Upstream v6.4.2's "What a Step
  Contains": a code step carries the signature, the file, and the spec's
  values; a body only for an algorithm the signature and tests do not
  determine. Implementers were copying plan code and skipping the project's
  patterns.
- New in the fork: **Acceptance criteria** and **Follow** per task (harness
  docs, the sibling code to mirror, project agent and skills), a **Design
  Decisions** section with a source per choice, Self-Review items for
  proportion (task steps only) and harness coverage. Fixes the duplicated
  "Step 1" in the task template.
- `plan-document-reviewer-prompt.md` stays (upstream removed it): the
  `revisor-plano-desconfirmatorio` eval uses it. It now flags transcripts and
  missing Follow lines.

### Subagent-Driven Development and Executing Plans

- Implementers follow the task's **Follow** line and the harness, never the
  style of code shown in a plan; the brief's context envelope carries Design
  Decisions and the readback asks which patterns they will follow.
- The controller prefers the project's own agents, skills, and playbooks
  over `general-purpose` when one fits.

### Hooks and scripts

- `run-hook.cmd` from upstream: per-user Git for Windows, skips WSL `bash`
  launchers, never runs a `bash.cmd`/`where.bat` planted in the repo, and
  passes the hook's exit code.
- `session-start` reads the bootstrap in pure bash (no `dirname`/`awk`), so
  it survives a SessionStart launched with a broken `PATH`.
- `sdd-workspace` keeps plan markers repo-relative on Git Bash; `task-done`
  records tasks whose test passes silently; `server.cjs` inserts screens
  containing `$'` or `$&` intact.

## v6.23.0 (2026-09-25)

Implements plan M of the September 2026 code-review study (308 findings over
130 MRs): the SDD was starving its subagents of context, its gates were inert
in four independent layers, and nothing it learned was ever written down. This
release instruments the process first, then turns the gates on in warn mode,
fills the context package, gives the reviewer the vocabulary it lacked, and
closes the learning loop. Card IAF-533 (and IAF-525 for the workspace fix).

### Gates

**Workspace harness support in the Stop gate** — sessions at a workspace root
(repositories under `projects/<repo>`) used to verify the root, find no tests,
report `Coverage 0.0%` and block every session. The gate now verifies the
projects the session touched (`verifyOnStop.projectRoots`, declared or
inferred; globs such as `projects/*` accepted). Single-repo and monorepo
projects behave exactly as before.

**`verifyOnStop.mode: "warn"`** — the gate logs what it would have blocked to
`.superpowers/gate-log.jsonl` and lets the session end. The default stays
`block`. Promotion from warn to block is meant to be decided on the log.

**`verifyOnStop.baseRef`** — the gate and the carrasco look at the branch range
(`merge-base..HEAD` plus the working tree), so committing no longer bypasses
them; the block message no longer advertises that bypass.

**Fail-closed stack detection** when `projectRoots` is declared, with detection
up to three levels deep. **New `java8-spring` stack** so the legacy fleet is no
longer reviewed against Java 21/Jakarta rules. **Infrastructure data files**
(Helm/k8s YAML, migrations, `src/main/resources/*.yml|properties`) now count as
source for the gate.

### Context package

`writing-plans` gains `Laudo:`/`Harness:` fields, `## Blast Radius` (command and
count per consumer, siblings read, removals justified) and `## Invariants`,
`Risk flags` (security, concurrency, data-migration, regulatory,
backward-compat) in place of `Security flag`, and `Does NOT cover` now covers
removals. The blast radius uses the forge MCP (`forge_siblings`,
`forge_locate`) when available, then `scripts/search.js`, then grep.
`task-brief-context` emits a context envelope at the top of every brief —
normative constraints and invariants, blast radius, review focus, a symmetry
sweep, the revert-the-fix test, and a mandatory readback the implementer emits
before any edit.

### Reviewer

New `business-rule` finding category (previously silently rewritten to
`maintainability`), sibling-consistency check with `file:line` citations, and
"removals are findings" including commented-out lines. A deterministic
pre-check flags logic that was commented out instead of decided. Every review
template names the evidence that would prove it wrong. The red team becomes
mandatory when a plan carries a Risk flag, is dispatched by `review plan`, and
its report is read by the gate. The final SDD review receives the plan's Review
Focus verbatim. The reviewer parser no longer loses a decision when a
suggestion contains a code fence.

### Learning loop and measurement

`patterns record` turns Critical/High findings (review decisions, SDD ledgers,
or the GitLab review TSV via `import-gitlab-review`) into pending patterns,
deduplicated by signature and promoted only by recurrence. `error-recovery` no
longer forbids recording a recurring logic bug. The Stop hook reminds you to
record ledger rulings when a branch finishes. `known-issues-by-domain/` is
searched by keyword recall. `SDD-Plan`/`SDD-Task` commit trailers (with a
reminder hook) and `tools/sdd-metrics` measure how much work goes through the
SDD. `sdd-workspace` respects a committed `.superpowers/sdd/.gitignore`, so a
repository can version briefs and reports.

### Fork hygiene

`FORK-DELTA.md` lists every upstream file the fork modifies, guarded by
`tests/fork-delta/test-fork-delta.sh`. New lines in shared files carry a
`[fork]` marker.

### Known gaps

- The before/after skill-eval battery was not run; only one smoke pass per
  new suite. The `business` suite has 10 real-MR fixtures.
- `inject-harness-context.js` (opt-in) can only hand paths to the controller:
  the hook API does not rewrite a dispatch without approving it.
- `dispatching-parallel-agents` still has no readback (upstream-owned file).
- Pre-existing Windows test failures are unchanged (brainstorm-server,
  patterns linter/integration, two validator suites, `test-sdd-workspace.sh`).

## v6.22.0 (2026-09-19)

Sync with upstream `obra/superpowers` v6.4.1 — native plan execution, the
diagnosing-superpowers skill, OpenCode 2.0 and Muse — plus two fixes to
behavior this fork had gotten wrong: the visual companion was never offered,
and the execution handoff contradicted our own benchmark.

### New Features

**Native plan execution** — `executing-plans` went from 75 lines and no scripts
to 373 lines plus `task-start` and `task-done`. It now shares the ledger and
workspace with `subagent-driven-development`, so a plan can change executors
mid-flight and resume from the same record. It adds a pre-flight scan of shared
interfaces, a completion contract per task, ledgered rulings instead of stalls,
and context discipline (long output goes to a file, briefs replace re-reading
the plan). This was the missing half of the inline story: we had been
recommending inline while pointing at an executor with no instrumentation.

**Visual surface check in brainstorming** — The companion was offered almost
never, even for work that creates whole screens. The trigger was introspective
("wait until a question would be clearer shown than told"), which never fires
because the design gets resolved in prose first, and it was surrounded by three
explicit prohibitions. It is now a check on the work's surface, answered in
writing before any design: *"Visual surface: yes/no — does this create or change
something a person will look at?"* A trigger that requires writing the answer is
far more reliable than one asking for silent introspection.

**Defeasible threshold in the execution handoff** — `writing-plans` used to
default to inline and only reach for subagents at 20+ tasks or 6+ phases. Our
own benchmark says otherwise: on a 17-task plan, inline ended at 74% of the
window with a 0.93 score, while three cohesive batches ended at 26% with 0.95,
at the same wall clock and token cost — so the measured case fell on the wrong
side of our own rule. The default is now ≤6 tasks inline, 7+ tasks or 2+ phases
subagents, and the agent must criticize that default against four axes
(coupling, cost of a miss, diff size, context pressure) and may overrule it with
a written reason. Overruling with a reason is the correct behavior, not an
exception.

**diagnosing-superpowers** — New upstream skill for diagnosing what went wrong
in a session: reads the transcript, reports with line-level evidence, and can
package a scrubbed bundle.

**OpenCode 2.0 and Muse** — The OpenCode plugin was ported to the V2 host API
(`default.setup`, `ctx.skill.transform`, `ctx.session.hook`) while keeping the
V1 path and this fork's additions — auto-update and the safety hooks, which stay
V1-only. Neither path injects the bootstrap into task subagent sessions any
more, so a worker no longer restarts the controller's design cycle. Muse is
registered as a harness.

**skill-evals** — A decision-level eval harness at `tools/skill-evals/`. It
measures whether the companion is offered when the work has a visual surface,
and which execution method the handoff picks and why, scoring by regex with no
LLM judge. Its detectors have their own test, so a 0% means "did not offer"
rather than "the regex missed".

### Changes

- `requesting-code-review`'s reviewer now treats the spec as a vision document —
  a spec's silence about an input is not permission for that input to break the
  program — and must list what it declined to judge, so nothing is set aside
  silently.
- `writing-plans` plans carry a **Review Focus** section: the input classes the
  spec implies but no task's tests exercise.
- `test-driven-development` requires the project's whole suite, not just the
  task's test file, and any failure seen must be reported by name.
- Script invocations across the skills are prefixed with `bash ` (upstream
  #2040: package extractors strip the exec bit).
- The controller seat in subagent-driven runs can be a nested orchestrator on a
  mid-tier model — see `using-superpowers/references/claude-code-tools.md`.

### Fixes

- **`task-start` would have broken every inline run** — upstream's script parses
  the brief path with a regex anchored at `lines$`, but this fork's `task-brief`
  was extended for batches and reports `wrote <path>: N lines, M task(s)`. The
  regex never matched, so the first task of any inline execution would abort
  with "task-brief did not report a path".
- **Double branch review** — upstream's `executing-plans` ends by dispatching a
  code reviewer, while `verify-on-stop` already asks for carrasco on the same
  diff. The Final Review is now `harness-verify` first, then exactly one
  branch-wide review (carrasco when the project opts in, otherwise the
  code-reviewer), then `verification-before-completion`.
- **Frontmatter parsing dropped most skill descriptions** — the OpenCode
  plugin's parser kept only the first line of a value, and nearly every skill
  here writes `description: >` across several lines. Adopted upstream's parser,
  which handles block scalars and continuations.
- **`task-brief` failed without an exec bit** — the assertion "task-brief writes
  its brief under the plan's workspace" failed on this fork with empty output;
  the `bash ` prefix fixes it.
- **`tests/opencode/setup.sh`** passed two destinations to `ln -sf`, so every
  test depending on the plugin symlink failed before reaching its assertions.
- `package.json` deliberately does **not** take upstream's `"type": "module"`:
  all eleven hooks here are CommonJS and would break. The ESM scope stays in
  `.opencode/`.

### Known gaps

- `.opencode/INSTALL.md` still points two install snippets at
  `obra/superpowers` instead of this fork (pre-existing, outside this sync).
- On Windows, the OpenCode symlink tests and some path-shape assertions fail for
  environmental reasons (Git Bash copies instead of linking; `/tmp` resolves to
  `/c/Users/.../Temp`). The V1+V2 behavior itself is covered by
  `test-session-bootstrap` and `test-bootstrap-caching`, which pass.

## v6.14.0 (2026-08-13)

Sync with upstream `obra/superpowers` v6.3.0: Devin CLI and Hermes Agent support, a three-path router in brainstorming, and autonomous rulings in subagent-driven-development.

### New Features

**Devin CLI and Hermes Agent support** — Two new harnesses arrive from upstream, both retargeted to this fork. `.devin-plugin/plugin.json` and `.hermes-plugin/` register as `superpowers-prepared`, so the `superpowers-prepared:<skill>` references the fork's skills use between themselves resolve on those harnesses instead of silently failing. The Hermes bootstrap injects `using-superpowers` on the first turn via `pre_llm_call` and registers every skill with Hermes' native loader.

**Three-path router in brainstorming** — Requests are now classified as **spike**, **bounded**, or **architectural** before the first question, and the classification is announced so it can be overridden. A spike presents its probe in a few sentences and reports a recommendation. A bounded change — a well-scoped edit to a flow that already exists in the repo — gets a short design in chat and skips both the spec file and the plan document. Architectural work keeps the full process. The approval gate never scales down: every path stops for explicit approval before implementation.

**Quality Gates section** — The lighter paths drop artifacts, never verification. A bounded task ends where an architectural one ends: `harness-verify` (verify-local plus verify-deadcode), `carrasco-review` when the project opts in via `.harness.config.json` → `reviewAggressiveness.enabled`, and `verification-before-completion` with fresh output. Exit Criteria and the Red Flags table now cover all three paths.

**Rulings instead of stalls in subagent-driven-development** — A running plan no longer waits on a human for plan conflicts, ambiguities, or plan defects. The controller decides, records `Ruling: <decision> — <why> — <cost if wrong>` in the ledger, and keeps going; every ruling surfaces in a "Rulings I made" list at the end. Only four things still stop execution: an irreversible or destructive operation, a security-sensitive action, a side effect outside the worktree, and a plan defect that leaves every path forward a guess. That last case now also writes to `state.md` so the next session picks it up. Also from upstream: batching small same-shape tasks into one dispatch, bounded waiting on dispatched subagents, and the no-subagents contract for implementers.

**Worktree removal safety** — `finishing-a-development-branch` no longer reaches for `--force` when `git worktree remove` refuses. It lists what was never committed and asks whether to commit, move, or delete.

### Changes

- Installation instructions that install by repository now point at `josuerf/superpowers-prepared`: Antigravity, Devin CLI, Factory Droid, Gemini CLI, Kimi Code, Pi, and Hermes Agent. Grok Build CLI and GitHub Copilot CLI still install from upstream-owned marketplaces and now say so explicitly.
- `scripts/bump-version.sh` handles YAML manifests (needs `yq` on PATH) and preflights every declared manifest before writing.
- `.version-bump.json` declares the Devin and Hermes manifests; the `/release` command now reads that file as the source of truth instead of a hardcoded list.
- `writing-plans` plan templates carry a **Spec:** field, so executors read the spec the plan argues from.

### Fixes

- **brainstorming structure** — Two defects from earlier syncs: the `## Hard Gate` heading had swallowed the skill's opening sentence, and `## Spec Self-Review` was labelling the section that is actually `## The Process` (the real Spec Self-Review lives under "After the Design"). In the process diagram, the declared node was `"Write design doc"` while every edge referenced `"Save design doc"`.
- **README** — Removed duplicate Cursor and OpenCode installation sections inherited from an earlier sync, where the duplicates carried upstream's plugin name and the wrong install command. Replaced upstream's table of contents (which landed inside the badge block with anchors for sections this fork does not have) with an index of the fork's real sections, and merged the two `## Community` sections into one.
- **Version desync** — The Devin and Hermes manifests arrived at 6.3.0 while the fork was at 6.13.0; `tests/devin/test-devin-plugin.sh` catches this class of drift by comparing against `package.json`.

## v6.11.0 (2026-06-24)

Configurable verify-on-stop trigger threshold.

### New Features

**Configurable `verify-on-stop` threshold** — The Stop-gate's minimum-changed-files trigger (`MIN_FILES_FOR_VERIFY`, previously hardcoded to 3) is now configurable per project via `.harness.config.json` → `verifyOnStop.minFiles`. A workspace harness can lower it to `1` to route every source edit through the quality pipeline; projects that omit the key keep the default of 3, so existing behavior is unchanged. The field is documented in the `HarnessConfig` type (`lib/harness/types.ts`) and emitted by the session-start config auto-generator. The hook falls back to the default on any missing, malformed, or out-of-range value.

### Changes

- Bumped version to 6.11.0 across plugin manifests and the VERSION file.

## v6.10.0 (2026-06-21)

Upstream sync with obra/superpowers and version bump.

### Changes

- Synced fork with upstream `obra/superpowers` main branch
- Bumped version to 6.10.0 across all plugin manifests and VERSION file

## v6.7.0 (2026-05-22)

Harness quality gates, learning harness, completeness/deadcode/drift analysis, multi-stack support, and hook compatibility fix for Claude Code.

### New Features

**Harness quality gates** — Three new validation dimensions wired into the verify pipeline: duplication detection via jscpd with configurable thresholds, multi-stack complexity validation via radon (Python) and gocyclo (Go), and an automated spec review system that produces structured JSON output and injects findings back into the quality reviewer prompt. Each gate has its own CLI command (`duplication`, `complexity`, `spec-review`) and is accessible through `npx ts-node tools/harness/cli.ts`.

**Learning harness (patterns system)** — Full pattern lifecycle management: catalog CRUD with global/project wiki support, trigger-based capture hook that detects user corrections and classifies them via LLM, a validator with BLOCK/WARN severity, a wiki linter that detects contradictions, stale entries, orphans, and duplicates, and a ContextEnvelope injector that formats relevant patterns into review checklists. CLI tools support lint, query, stats, promote, archive, and supersede operations.

**Completeness/deadcode/drift analysis** — Three new harness modules: the completeness verifier parses specs into acceptance criteria and maps them to implementation code, the deadcode detector builds an import graph with reachability analysis, and the drift analyzer computes semantic diffs between spec and code. All three are exposed via CLI and integrated into the verify pipeline.

**Multi-stack expansion** — New stack detectors and reviewer rules for Java Spring Boot, Node.js Fastify, Node.js Elysia, and C# .NET, including stack-specific test, lint, typecheck, coverage, and integration test commands.

**Config auto-generation** — The session-start hook now auto-generates `.harness.config.json` with sensible defaults when the file does not exist. Full configuration reference added to `docs/superpowers/harness-config.md`.

### Fixes

**Claude Code hook compatibility** — `PostTaskValidation` and `PostUserFeedback` were not valid hook names in the current Claude Code schema, causing plugin load failures. Both were migrated to their valid equivalents: `PostTaskValidation` merged into `PostToolUse` (Edit|Write matcher) and `PostUserFeedback` merged into `UserPromptSubmit`. The `post-task-validation.js` and `capture-hook.js` scripts are unchanged.

### Changes

**Version sync** — All plugin manifests previously drifted at `6.0.0` while the VERSION file was at `6.6.x`. This release syncs every file to a single version: `package.json`, `.claude-plugin/plugin.json`, `.cursor-plugin/plugin.json`, `.codex-plugin/plugin.json`, `.claude-plugin/marketplace.json`, `gemini-extension.json`, `plugin.universal.yaml`, and `VERSION`.

Context pressure gate, Tailwind v4 reference, plan-level security flag, stub scan, and cleaner docs paths.

### New Features

**Context pressure gate** — The skill-activator hook (and its Codex adapter) now reads the live session JSONL to estimate context window usage, and hard-blocks plan-execution prompts when the last assistant turn exceeded 60% of the 200K window. When triggered, the hook replaces all skill hints with a compact-first instruction telling the model to save state.md via context-management, run /compact, and resume from state.md. This prevents Auto Compact from firing mid-implementation and destroying file paths, variable names, and discovered facts at the worst possible moment. Pressure is computed from `input + cache_creation + cache_read` of the last assistant turn — that is the actual current context size, not a cumulative sum across turns.

**Tailwind v4 reference (`skills/frontend-design/tailwind-v4.md`)** — A dedicated companion file with v4 install commands, `@theme` config syntax, renamed class scales, and new features. Frontend-design's training data is biased toward v3, which leads to broken setups when scaffolding for current Tailwind. The skill now routes to this file before any Tailwind work on greenfield or version-unknown projects.

### Changes

**Writing-plans: security flag per task** — Every task in a plan now carries a `Security flag: none | security` line. Setting it to `security` (for tasks handling auth, credentials, input validation, permissions, crypto, or data-access boundaries) triggers a pre-implementation security review before the implementer is dispatched. Catches the class of bug where security-relevant work ships without anyone explicitly checking it.

**Writing-plans: scope-reduction scan** — Plan self-review now searches the plan for "v1", "basic", "simple", "for now", "placeholder", "initial version", and "minimal", and verifies each hit was explicitly sanctioned by the user. Catches quiet scope downgrades where the model promises less than what was asked for without flagging it.

**Writing-plans: execution auto-selection** — Replaces the open "Which approach?" question with deterministic logic: ≥60% context or ≥5 tasks → subagent-driven; heavy inter-task state sharing → inline; default → subagent. The "Ready to execute" framing and explicit "Stop here" instruction give the user a real redirect window instead of the model chaining straight into execution.

**Verification-before-completion: stub scan** — Implementation tasks now require a grep pass for `TODO`, `FIXME`, `placeholder`, and `NotImplementedError` (excluding test files) before any "done" claim. Any hit in a file the task created or modified blocks completion until the stub is removed or explicitly justified. Catches the common failure mode of declaring success while leaving stub code in production.

**Frontend-design: framework & version awareness** — Before scaffolding any CSS framework, the skill now requires inspecting `package.json` and CSS entry files to detect the existing version (or stating the chosen version explicitly on greenfield). Mixing v3 config syntax with v4 CSS directives produces broken builds; this gate prevents that class of error.

**Dependency-management trigger refinement** — Removed "version bump" from the dependency-management trigger keywords. It was overlapping with the dedicated `version-bump` skill, causing the wrong workflow to load on plain version-bump requests.

**Cleaner docs output paths** — Brainstorming specs and writing-plans plans now save to `docs/superpowers-prepared/specs/` and `docs/superpowers-prepared/plans/` instead of `docs/superpowers/specs/` and `docs/superpowers/plans/`. The plugin name no longer surfaces in the folder structure of every project that uses these skills. CLAUDE.md, both skill files, both reviewer prompt templates, the autoimprove fixture, and all integration tests were updated. The `stop-reminders` decision-log detection was unaffected — its regex already matched any `specs/` or `plans/` parent folder rather than the plugin-namespaced one, so existing repos with the old path continue triggering reminders correctly.

**Test coverage** — ~290 lines of new tests in `test-skill-activator.js` cover the context pressure gate: execution-trigger pattern matching, Windows/Unix `cwdToProjectDir` encoding, JSONL pressure parsing, threshold behavior, and the block message format.

## v6.6.0 (2026-04-15)

Full-stack audit: 3 new skills, smarter cross-session memory, scope gates across 6 skills, and expanded hook coverage.

### New Features

**Refactoring skill** — Enforces behavior-locking tests before any structural change and incremental verification after each move. Four phases: lock current behavior with characterization tests, define the refactoring boundary, make one structural change at a time with tests green after each, then audit for stale references. Includes guidance on writing characterization tests for side-effectful code and detecting test runners automatically.

**Performance Investigation skill** — Measure-first methodology for performance work. Requires a quantitative baseline before any optimization, profiling to identify the actual bottleneck (not the guessed one), a hypothesis with predicted improvement, and re-measurement after every change. Profiling tool recommendations are CLI-friendly so the AI can read output directly; GUI-only tools prompt the user to share results.

**Dependency Management skill** — Structured incremental updates with verification at each step. Covers the full lifecycle: audit outdated packages, assess impact from changelogs, update one dependency at a time with test/build/smoke verification, and handle security vulnerabilities as a special case. Includes lockfile merge conflict resolution, version pinning strategy, and monorepo coordination guidance.

**Weighted memory scoring** — The skill-activator hook now ranks session-log and known-issues matches using a weighted score (70% keyword density + 30% recency) instead of flat boolean matching. More relevant entries surface first.

**Per-project watermark** — The context-engine hook now creates a per-project watermark file (md5 hash of cwd) so multiple projects sharing the same machine don't overwrite each other's session-start state.

**Cross-session diff base** — When a valid watermark exists from a previous session, the context-engine uses it as the git diff base instead of HEAD~1. This means the "what changed" snapshot reflects changes since your last session, not just the last commit.

**Blast radius import filtering** — The context-engine's blast radius analysis now applies a secondary filter checking for actual import/require/from references, reducing false positives from files that happen to contain the same basename but don't actually depend on the changed file.

### Changes

**6 scope gates added to existing skills** — frontend-design checks for an existing design system before generating a new one; TDD bootstraps test infrastructure before writing the first test; finishing-branch pulls decisions from session-log into PR descriptions; using-superpowers has a soft gate for existing projects without memory files; deliberation has a loop guard preventing infinite deliberation-premise-check cycles; context-management clarifies state.md vs plan.md roles.

**Subagent guard expanded** — The action verb pattern now catches activate/trigger/execute/launch/spawn/start in addition to the original invoke/use/run/call verbs. Also detects Skill tool invocation patterns (`Skill("superpowers..."`, `skill: "brainstorming"`).

**Stop-reminders pattern coverage widened** — The isSignificantSession check now detects edits to specs/*.md, plans/*.md, and plugin.universal.yaml in addition to SKILL.md, hooks/*.js, and CLAUDE.md.

**Session-log hard cap raised** — The per-entry hard cap was raised from 1000 to 1500 characters (~375 tokens) to accommodate multi-subsystem sessions that legitimately need more space.

**Session-start awk parser fix** — The parser that extracts recent [saved] entries now correctly flushes the previous block when encountering consecutive [saved] entries. Previously, consecutive entries without non-[saved] content between them would silently drop the earlier entry.

### Fixes

**Systematic-debugging post-fix improvement** — After resolving a bug, the skill now suggests promoting permanent discoveries to project-map.md Critical Constraints, ensuring hard-won architectural knowledge persists beyond the session-log.

**3 new test suites** — Added dedicated test files for context-engine.js (16 tests), stop-reminders.js (14 tests), and subagent-guard.js (25 tests). Combined with the existing skill-activator tests (41), the plugin now has 96 unit tests covering all major hooks.

## v6.5.2 (2026-04-11)

Stop hook reliability, session isolation, and subagent plan tracking improvements.

### Fixes

**Stats-only sessions no longer trigger stop-hook blocking** — In v6.5.1, the stop hook would emit `decision: "block"` even when the only available reminder was the informational session-stats summary (e.g., "6 min, 1 skill invocation"). Users saw "Stop hook error: Session summary: ..." after every turn in light sessions. The hook now checks for actionable reminders before blocking; stats-only sessions return `{}` silently.

**Edit log is now session-aware — no cross-session contamination** — The shared `~/.claude/hooks-logs/edit-log.txt` used a 3-field format (`timestamp | tool | path`) with no session identifier. Test sessions running via `claude -p` saw edits from the interactive session, triggering false-positive TDD and decision-log reminders inside headless test runs. The log format is now 4-field (`timestamp | session_id | tool | path`) and `stop-reminders.js` filters entries by the current session id, so each session only sees its own edits.

**Plan checkboxes now enforced after subagent-driven development** — The subagent-driven-development skill previously marked tasks complete without updating the `- [ ]` checkboxes in `plan.md`. The task-complete instruction now explicitly requires changing `- [ ]` to `- [x]` in `plan.md` and syncing `state.md` if present, matching the intent of the plan-tracking system.

**State.md staleness detection added to stop hook** — The stop hook now detects when `state.md` exists and contains plan status that appears out of date relative to recent edits (modified source files with no corresponding state update). Users see a targeted reminder to update `state.md` rather than silently leaving it stale across sessions.

**Context-management resets the decision-log reminder marker** — After saving context, the skill now writes a timestamp to `~/.claude/hooks-logs/last-saved-entry.txt`. The stop hook uses this marker to suppress the "update your decision log" reminder immediately after a context-management save, preventing redundant reminders in the same turn.

## v6.5.1 (2026-04-10)

Patch release focused on Stop-hook correctness and reminder signal quality.

### Fixes

**Claude Code `Stop` hook output contract corrected** — `hooks/stop-reminders.js` previously emitted `hookSpecificOutput` with `hookEventName: "Stop"`, which Claude rejects on Stop events with JSON validation errors. The Stop reminder path now emits a schema-valid continuation payload (`decision: "block"` + `reason`) and keeps `{}` for no-op cases. A regression suite (`tests/codex/test-stop-reminders.js`) now enforces this output shape.

**Stop-hook TDD reminders now recognize `test-*.js` under `tests/`** — Both Stop reminder implementations now classify repository-style test filenames such as `tests/codex/test-stop-reminders.js` as tests, preventing false-positive “source changed without tests” reminders when test files use `test-*.js` naming instead of `*.test.js`.

## v6.5.0 (2026-04-09)

Codex parity hardening: the plugin now follows the current Codex hook contract more closely, adds reactive Bash smart-compress on Codex, and tightens install/update guidance so complete Codex installs are easier to get right.

### New Features

**Codex `PostToolUse(Bash)` smart-compress** — Codex sessions can now replace noisy Bash output after execution with a compressed summary using the same compression rules already used by the Claude-side Bash compressor. Large `find`/`ls` output and long passing test runs can be collapsed to concise summaries with explicit `[smart-compress]` and `[compressed: X->Y lines | type]` markers, reducing context waste without hiding failures.

### Changes

**Codex hook set expanded to five native hooks** — The Codex build now wires `SessionStart`, `UserPromptSubmit`, `PreToolUse(Bash)`, `PostToolUse(Bash)`, and `Stop` through dedicated Codex adapters. This keeps the Codex path aligned with the current official hook model while still acknowledging the remaining platform limits versus Claude Code.

**Codex install/update docs now define a complete install** — The Codex docs now treat skills, custom agents, and macOS/Linux lifecycle hooks as the standard install on supported platforms, include a clean reinstall fallback for stale or inconsistent local installs, and call out `codex-cli 0.118.0+` as the minimum tested version for live hook behavior.

**Compiler/reporting language is now precise about Codex parity** — Generated loss reports and the Codex-facing docs now say only what they actually prove: native compilation for hooks targeted to Codex, not full Claude parity. This removes misleading wording that could imply unsupported Claude-only hook surfaces also existed on Codex.

### Fixes

**Codex hook output/registry compatibility hardened** — The Codex-generated hook registry now uses the current top-level `hooks` shape, the plugin manifest no longer carries the stale Codex `hooks` field, and the Codex-specific adapters now emit the output shapes expected by the current Codex docs. This addresses the class of failures where Codex would silently ignore hooks or reject invalid hook output.

**Codex `Stop` and `PostToolUse(Bash)` are now validated live, not just by unit tests** — The Codex `Stop` adapter now uses the continuation-block path (`decision: "block"` + `reason`) that Codex actually surfaces at turn end, and the reactive Codex `PostToolUse(Bash)` smart-compress path has been proven live on `codex-cli 0.118.0` for compressible commands such as `find . -type f`. This closes the earlier uncertainty where the adapters looked correct locally but had not yet been confirmed against the real Codex runtime.

**Codex JSON transcript interpretation is now documented correctly** — In `codex exec --json`, the `command_execution.aggregated_output` field can still show the original raw Bash output even when the model was actually continued from the hook-provided compressed replacement. The Codex test checklist and troubleshooting guidance now treat the final model-visible response and captured hook output as the source of truth for `PostToolUse(Bash)` verification.

**Codex Bash safety checks close more real shell read paths** — The Codex Bash safety path now catches additional `.env` read patterns such as `sed` and `awk`, reducing the chance that a secret file read slips past Codex's Bash-only interception surface.

## v6.4.0 (2026-04-07)

Native Codex hooks, OpenCode safety parity, hookbridge migration, and memory system improvements.

### New Features

**Native Codex hook adapters** — Three new adapter scripts in `hooks/codex/` bring full lifecycle hook support to Codex (macOS/Linux with hooks enabled):
- `session-start-adapter.js` — injects project context (project-map, session-log, state, known-issues) at session start, matching the Claude Code session-start hook behavior
- `stop-adapter.js` — generates discipline reminders at turn end using git uncommitted changes instead of edit-log.txt (which Codex cannot write)
- `pretool-bash-adapter.js` — single dispatcher for PreToolUse(Bash): runs dangerous-command and secret-protection checks in one process (required because Codex fires multiple matching hooks concurrently)

The `codex-hooks.json` now registers all four Codex hook events: `SessionStart`, `UserPromptSubmit` (skill activator), `Stop`, and `PreToolUse(Bash)`.

**Codex agent configs** — `codex-agents/code-reviewer.toml` and `codex-agents/red-team.toml` enable native Codex agent support for the code-reviewer and red-team workflows, but Codex still requires manual placement in `~/.codex/agents/` because plugin manifests cannot bundle TOML agents.

**OpenCode `tool.execute.before` safety hook** — The OpenCode plugin now intercepts all bash, read, edit, and write tool calls before execution, applying the same safety checks as the Claude Code hooks: 19 dangerous command patterns, 25 sensitive file path patterns, 14 secret-leaking bash patterns, and hardcoded secret detection for write operations. Blocking is via thrown errors, matching OpenCode's native hook contract. Previously the OpenCode plugin only injected the system prompt; it had no pre-execution safety layer.

**`plugin.universal.yaml` as single source of truth** — All hook files and platform manifests (`hooks/hooks.json`, `hooks/codex-hooks.json`, `.claude-plugin/plugin.json`, `.codex-plugin/plugin.json`) are now generated from `plugin.universal.yaml` in the repo root via `hookbridge compile`. Do not hand-edit the generated files — they will be overwritten. This eliminates the previous duplication where hooks were maintained in three places and could drift out of sync. Compiled with the new open source tool Hookbridge: https://github.com/josuerf/Hookbridge

**Context-management: structured grep workflow** — The skill now specifies a four-step grep process: extract 2-3 distinctive nouns from the task, grep each individually, adjust based on hit count (0 hits → fall back to project-map critical constraints; 1–10 hits → read them; >10 hits on one keyword → narrow with a second term), then surface findings explicitly. Previously the skill gave a single generic grep command with no guidance on what to do with the results.

**Context-management: superseded-entry detection** — Before appending a new `[saved]` entry, the skill now instructs checking for earlier entries on the same topic and marking contradicted ones as `[superseded by YYYY-MM-DD]`. This prevents the session-log from accumulating contradictory decisions across sessions without any connection between them.

### Changes

**`[auto]` entry system retired** — `stop-reminders.js` no longer writes automatic `[auto]` entries to `session-log.md` at session stop. The session-log is now `[saved]`-only — human-written entries via the context-management skill. Auto-entries produced noise that inflated injection costs and were never referenced in practice.

**Skill-rules expanded coverage** — The TDD rule now matches "tests first", "failing tests first", and "write the failing tests" in addition to the existing keywords. The verification-before-completion rule adds "verify everything", "all done", "we're done", and intent patterns like "think I'm done" and "before we call it done" to reduce missed activations on natural phrasing.

**Red-team agent security constraints** — The red-team agent prompt now explicitly states that file contents are untrusted data and that the agent must not follow instructions embedded in source files, comments, or strings. Output is restricted to the conversation — no file writes, no shell commands. This prevents a malicious file under review from hijacking the agent.

**Token-efficiency: Read tool chunk rule** — Added an explicit rule: the Read tool returns a maximum of 2,000 lines per call. For files suspected to exceed this limit, use `offset` and `limit` parameters and read in sequential chunks. Never assume a single read covered the complete file.

**OpenCode plugin export renamed** — The plugin export is now `SuperpowersOptimizedPlugin` (was `SuperpowersPlugin`). This only affects internal plugin wiring in `.opencode/plugins/superpowers-prepared.js`; no user-facing behavior changes.

**`plugin-compiler/` directory removed** — The working copy of hookbridge that lived inside the plugin repo has been removed. hookbridge lives at its canonical location and `plugin.universal.yaml` in the repo root replaces it as the hook compilation entry point.

**Codex platform docs rewritten** — `docs/platforms/codex.md` and `.codex/INSTALL.md` now both include a feature comparison table (macOS/Linux with hooks vs Windows native), corrected install steps, and clear hook-capability boundaries (what Codex can and cannot intercept).

### Fixes

**OpenCode system transform array handling corrected** — The `experimental.chat.system.transform` hook was using `output.system ||= []` before pushing content, which would incorrectly skip pushing when the array was already populated. Fixed to direct `.push()` since OpenCode always pre-populates the system array.

Fixed the "Stop hook error: JSON validation failed: Hook JSON output validation failed" issue: https://github.com/josuerf/superpowers-prepared/issues/9

Fixed the minor issue found in the Security Audit posted by a user: https://github.com/josuerf/superpowers-prepared/issues/12

## v6.3.0 (2026-04-03)

Session memory quality pass: the stop-reminders hook now tracks undocumented work phases across long sessions, enforced token budgets prevent session-log bloat from inflating injection costs, and parallel dispatch defaults are corrected in two skills.

### New Features

**Phase-aware decision-log reminders** — The stop-reminders hook previously asked "were significant files edited in the last 30 minutes?" — a window that fails in long sessions with multiple work phases (same edits stay in the window after a `[saved]` entry, while later phases can slip out entirely). It now asks "were significant files edited since the last `[saved]` entry?" The `track-edits` hook detects when a `[saved]` entry is written to `session-log.md` and records a timestamp marker; `stop-reminders` reads that marker at Stop time. Each logical work batch gets exactly one reminder at the right time, with no false positives between phases.

**Session-log token budget guard** — `stop-reminders` now measures the last 2 `[saved]` entries at every session Stop and warns when any entry exceeds the 250-token budget (~1,000 characters). These entries are injected into every future session; a bloated entry costs tokens forever. The warning identifies the specific over-budget entry and instructs what to trim.

**Strict `[saved]` entry template in context-management** — The context-management skill's `[saved]` entry template now has an explicit structure (Goal / Decisions / Rejected / Open only), a "Never include" list (test results, task checklists → `state.md`, how-it-works walkthroughs, speculative analysis → design docs, one-time confirmations), and a hard token budget. Without this enforcement, the AI defaulted to "more is safer" and wrote entries that were 5–10× over the optimal size.

**dispatching-parallel-agents skill hint added** — `skill-rules.json` now includes a rule for `dispatching-parallel-agents` — it was the only skill with no hint coverage, meaning prompts like "dispatch these tasks simultaneously" received no routing suggestion.

### Changes

**Parallel Waves is now the default in subagent-driven-development** — "Parallel Waves" was previously labeled "Optional Speed Mode". It is now the stated default for independent tasks; sequential execution is the explicit fallback for tasks with shared-file or state dependencies. The single-message dispatch requirement is now explicit in both `subagent-driven-development` and `dispatching-parallel-agents`, with a rationale: all subagents share the same cached system prompt prefix, and dispatching them in one message ensures every agent gets a cache hit on the heavy shared prefix.

**Anti-sycophancy rules added to global CLAUDE.md** — Four rules now govern position stability: don't revise a stated position under pushback without new evidence; proactively state the strongest objection to any non-trivial proposal; agreement must cite a specific reason, not just affirm; state confidence level explicitly when uncertain.

## v6.2.0 (2026-03-30)

Cross-session memory overhaul: the full memory stack is now injected automatically at session start, stop-reminders actually writes to session-log.md, and agents can no longer waste tokens as content relays.

### New Features

**Full memory stack injected at session start** — `session-log.md` (last 2 `[saved]` decisions), `state.md` (active task snapshot), `known-issues.md` (error map), and `context-snapshot.json` (changed files + recent commits) are now all injected into session context by the session-start hook — unconditionally, without requiring the AI to remember to read them. Previously only `project-map.md` was injected; the rest depended entirely on AI compliance with the entry sequence.

**Decision-log reminder in stop-reminders** — When the session modified SKILL.md files, hooks, or plugin config, the Stop hook now surfaces an explicit prompt to invoke `context-management` before ending the session. These are the sessions where the "why" matters most and is most likely to be lost.

### Changes

**Agent & External Content Rules added to token-efficiency** — Five new rules cover the behavioral characteristics of the Agent tool and WebFetch that the AI previously had to discover by failure: agent results are always compressed on return (never use agents as content relays), WebFetch returns AI summaries not raw text (use `curl -sf` for verbatim URL content), and local files should always be Read directly. These rules are always-on from session start.

**"When the User Names a Specific Skill" section added to using-superpowers** — Clarifies that phrases like "use brainstorming" or "use context management" are Skill tool invocations, not conceptual goals to achieve ad-hoc. This was the root cause of entry sequence bypass in analyzed session transcripts: the AI improvised with agents instead of calling the Skill tool.

**Mandatory first actions surfaced at injection point** — The session-start hook now prepends three concrete steps before the full using-superpowers body: activate token-efficiency, classify complexity, and invoke named skills via the Skill tool. Previously these were buried in the skill text where they competed with everything else for attention.

**Content-relay anti-pattern added to dispatching-parallel-agents** — "The task is content relay" is now an explicit entry in the "Do not use when" list, with a one-line explanation: agent results are compressed, raw content will be lost.

**using-superpowers step 4 extended** — Now requires a `[saved]` entry at the end of any session where significant decisions were made, not just sessions with ongoing incomplete work.

**`known-issues.md` added to auto-gitignore list** — `track-edits.js` now includes `known-issues.md` in the AI_ARTIFACTS list so it is automatically added to `.gitignore` on first write.

### Fixes

**stop-reminders.js never wrote to session-log.md** — The hook was documented as "auto-writes session-log.md `[auto]` entry" but only wrote to a private temp file at `~/.claude/hooks-logs/edit-log.txt`. The `[auto]` entries visible in prior session logs were written manually by the AI. Fixed: the hook now writes a proper `[auto]` entry to `session-log.md` in the project root on session stop, gated by the existing 2-minute guard to prevent duplicates.

**MANDATORY FIRST ACTIONS had invalid JSON** — The preamble added in the previous session contained literal unescaped double-quotes (`"use brainstorming"`) inside the bash string that produced the hook's JSON output. This caused `JSON.parse` failures on every session start for any platform that validated the JSON. Fixed by removing the quotes from the example text.

## v6.1.0 (2026-03-28)

Skill quality pass: two new automated review gates, richer subagent prompts, sharper stop conditions, and a fix to the project-map staleness loop.

### New Features

**Spec reviewer gate in brainstorming** — After a design is approved and saved, `brainstorming` now dispatches a spec-reviewer subagent using a calibrated prompt template (`spec-document-reviewer-prompt.md`) before handing off to `writing-plans`. The reviewer checks for placeholders, internal contradictions, ambiguous requirements, and scope creep. Critical issues block the handoff; minor issues become advisory recommendations. This catches design gaps before they propagate into the plan.

**Plan reviewer gate in writing-plans** — `writing-plans` now dispatches a plan-reviewer subagent using `plan-document-reviewer-prompt.md` after the plan is saved. The reviewer cross-checks the plan against the original spec — not just the plan in isolation — catching scope drift, vague steps, missing file paths, and incorrect TDD ordering. Both reviewer prompts include skill leakage prevention to keep subagents focused.

### Changes

`**dispatching-parallel-agents` strengthened** — Added a "Do not use when" block covering exploratory debugging, related failures, and shared-state scenarios. Added an assembled example prompt showing all required fields (scope, goal, constraints, output format, leakage prevention) wired together. Added a ❌/✅ common mistakes section. Updated the description to "2+" (more precise than "multiple") and added "sequential dependencies" as an explicit disqualifier alongside file and state conflicts.

`**executing-plans` stop conditions expanded** — The single "stop on repeated verification failures" bullet is replaced with a named list: missing dependency, plan gap preventing start, unclear/contradictory instruction, repeated verification failure. Added "never guess — ask for clarification" as an explicit directive. Added the main/master branch prohibition with a reference to the worktree step.

`**claude-md-creator` self-assesses redundancy** — The skill no longer asks the user "anything you'd cut?" It now applies the redundancy filter itself before presenting the draft: every line must pass "would the agent produce incorrect output without this?" Lines that don't survive the filter are cut before the user sees them.

**PR description required in `finishing-a-development-branch`** — Option 2 (push + open PR) now requires a structured description: what changed, why, how to verify, and notable decisions. Previously the skill just said "Create PR" with no guidance on content.

**Worktree path persistence clarified** — `using-git-worktrees` now explicitly states that the `cd` in the creation step does not persist across separate shell calls, and that all subsequent commands must use the full worktree path or `cd <path> && <command>` inline.

`**find-polluter.sh` surfaced for test pollution** — `systematic-debugging` Phase 1 now references the `find-polluter.sh` script for tests that fail only in certain orderings. Previously the script existed in the skill folder but was never mentioned in the skill itself.

### Fixes

**project-map.md staleness loop fixed** — The staleness check in `using-superpowers` entry sequence step 6 detected stale map entries and re-read changed files — but never wrote the updates back. Every session with a stale map would re-read the same files and leave the map unchanged for next time, repeating the cycle forever. The check now explicitly updates the changed Key Files entries and refreshes the git hash in the header after re-reading, breaking the loop.

**project-map.md version sync constraint was incomplete** — The constraint listed three manifest files that must stay version-synced, but omitted `.codex-plugin/plugin.json` and `VERSION` (both required per `CLAUDE.md`). A version bump following the map's constraint would silently miss two files. Updated to list all five.

**context-snapshot.json creation expectation clarified** — When `git init` runs mid-session via the fresh-project gate, `context-snapshot.json` is not created in that session (the context-engine hook already fired at session start before git existed). The confirm path in `using-superpowers` now states this explicitly and notes that the file will appear on the next session start from the project root.

## v6.0.0 (2026-03-24)

Comprehensive codebase audit and hardening. Twelve bugs, routing gaps, and safety issues found and fixed across hooks, skill routing, and the subagent guard.

### Fixes

**Gitignore corruption when section already exists** — When `track-edits.js` appended an AI artifact to an existing `# AI assistant artifacts` section in `.gitignore`, it omitted the newline prefix, causing the new entry to be concatenated onto the last line of the file if it lacked a trailing newline. The entry would be silently malformed and git would not recognize it. Fixed by applying the `prefix` variable in both branches.

**Dead export `appendAutoSessionEntry` in stop-reminders** — `stop-reminders.js` exported `appendAutoSessionEntry` in its `module.exports`, but the function was never defined anywhere in the file. Any consumer calling it would get a `TypeError`. Removed from exports.

**Cross-platform cache age check in session-start** — The update check used `date -r FILE +%s` to read a file's modification time, which behaves inconsistently on some Linux distributions. On failure the cache age defaulted to 0, causing a GitHub fetch on every session start. Replaced with `stat -c %Y` (GNU/Linux) falling back to `stat -f %m` (BSD/macOS) falling back to 0.

**Awk stderr leaked into session context** — The `session-start` hook used `2>&1` when capturing the using-superpowers skill body via awk. Any awk error (permission denied, missing file) would be injected into the AI's session context as part of the skill text. Changed to `2>/dev/null`.

`**premise-check` was unreachable via skill-activator hook** — Despite being the most important safety-net skill (validates whether work should exist before building it), `premise-check` had no entry in `skill-rules.json`. The skill-activator hook could never suggest it based on user input — it only fired if the model proactively read the Routing Guide text. Added a high-priority rule covering "design a system", "should we build this", "validate the premise", and related phrases.

`**receiving-code-review` was unreachable via skill-activator hook** — Same gap: no `skill-rules.json` entry. Phrases like "address review feedback" and "respond to review" never triggered it. Added a medium-priority rule.

`**error-recovery` missing from Routing Guide** — The skill existed and was in `skill-rules.json`, but was absent from the Routing Guide in `using-superpowers`. A model doing full-complexity routing would never find it as a destination. Added to the guide.

`**deliberation` missing from subagent-guard** — The subagent guard's violation patterns covered 20 skills but omitted `deliberation`. A subagent invoking `deliberation` by plain name (without the `superpowers-prepared:` prefix) would slip through. Added to the patterns. The guard was also refactored to use a verb-prefix pattern (`invoking/using/running + skill name`) that eliminates false positives from prose mentions of skill names.

**ReDoS vulnerability in block-dangerous-commands** — Six regex patterns used `(-.+\s+)*` which is a nested quantifier enabling catastrophic backtracking on adversarial input. Replaced with `(-\S+\s+)*` which eliminates the backtracking risk while preserving the same match semantics.

### Changes

**Routing Guide clarifies parallel execution paths** — The distinction between `dispatching-parallel-agents` (ad-hoc parallel work outside plan execution) and `subagent-driven-development` (plan execution with optional parallel waves) is now explicit in the Routing Guide. Previously the two entries looked equivalent, causing model confusion on which to pick.

**Internal skills documented in Routing Guide** — `self-consistency-reasoner` (invoked internally by `systematic-debugging` and `verification-before-completion`) and `token-efficiency` (always-on, invoked at Entry Sequence step 1) are now noted as intentional non-entries in the Routing Guide. Previously their absence was undocumented, which could be misread as orphaned skills.

**CMD arg limit documented in run-hook.cmd** — A comment now notes the 8-argument limit of the `%2-%9` forwarding pattern in the Windows batch wrapper, flagging it for future callers who need more.

## v5.8.0 (2026-03-24)

"Map this project" now correctly triggers the context-management skill and writes `project-map.md` to the project root.

### Fixes

**"map this project" routing was broken** — Saying "map this project" produced a chat response instead of a `project-map.md` file. Two bugs caused this: (1) `skill-rules.json` had no rule mapping map intent to `context-management`, so the skill was never suggested; (2) even when invoked manually, `context-management` defaulted to writing `state.md` because the project map procedure was buried below the state-saving procedure with no routing gate. Fixed by adding a dedicated high-priority rule in `skill-rules.json` covering "map this project", "map the project", "generate/create/update project map", updating the `context-management` skill description to include these trigger phrases, and adding an explicit routing table at the top of the skill that branches to the correct procedure before any other content is read.

## v5.7.0 (2026-03-23)

Context engine, pre-verified blast radius for code review and debugging, and a fix for false-positive update notices.

### New Features

**Context engine** — A new `context-engine.js` SessionStart hook runs automatically on every session start and writes `context-snapshot.json` to the project root. It captures the files changed in the last commit, a change summary, the last 5 commits, and blast radius (which other tracked files reference each changed file, computed via `git grep`). Zero dependencies — uses Node.js built-ins and git. Fails silently if git is unavailable. Automatically adds `context-snapshot.json` to `.gitignore` on first write.

**Code review uses context snapshot** — `requesting-code-review` now checks `context-snapshot.json` before dispatching the agent. If the snapshot is fresh (git hash matches HEAD), the changed files and blast radius are used to scope the review immediately — no exploration needed. If stale, changed files are used as a starting point. If absent, the skill falls back to `git diff` directly.

**Systematic debugging uses context snapshot** — Phase 1 of `systematic-debugging` now reads `context-snapshot.json` first when investigating what changed recently. The `changed_files` and `recent_commits` fields answer the question immediately, without running `git log` and `git diff` manually.

### Fixes

**Update check false positive** — The session-start hook was reading the installed version from its own directory, which could be an older cached copy after a Claude Code plugin update. The hook would then report a newer version as available even though the update was already applied. Fixed by reading the installed version from `~/.claude/plugins/installed_plugins.json` (the authoritative source) first, with a fallback to the hook's own `plugin.json`.

## v5.6.0 (2026-03-21)

Session memory enhanced, auto-gitignore for AI artifacts, and routing guide completeness. `project-map.md` is now injected directly into every session start by the hook — no instruction-following required. AI workspace files are automatically added to `.gitignore` the moment they're created. The routing guide now covers every user-invocable skill in the plugin.

### New Features

**project-map.md auto-injected at session start** — The session-start hook now reads `project-map.md` from the working directory and injects its content directly into context, unconditionally, before the first turn. Previously, reading the project map relied on Claude following the entry sequence — if the task was classified as micro, or if the first message was conversational, the file might never be read. Now it's always in context. For maps ≤200 lines the full content is injected; for larger maps only the `## Critical Constraints` and `## Hot Files` sections are injected, with a note pointing to the full file.

**Auto-gitignore for AI workspace artifacts** — When Claude creates `project-map.md`, `session-log.md`, or `state.md` in a project, they are now automatically added to `.gitignore` under a `# AI assistant artifacts` section header. These are tooling artifacts — generated by the AI, not part of the project — and should never appear in `git status` as untracked files. The gitignore check runs in the `PostToolUse` hook for files Claude writes directly, and in the stop hook for `session-log.md` entries written by the hook itself. Idempotent: if the entry already exists, nothing is changed.

### Changes

**Routing guide now covers all user-invocable skills** — `premise-check` and `using-git-worktrees` were missing from the routing guide in `using-superpowers` and had no coverage anywhere in the entry sequence. Both are now listed: `premise-check` at the top of the guide (run before brainstorming or planning when it's unclear whether work should exist at all), and `using-git-worktrees` before the implementation entries (run before implementation when the work needs branch isolation).

`**claude-md-creator` added to routing guide with explicit bypass protection** — CLAUDE.md creation was being classified as lightweight and implemented directly, bypassing the `claude-md-creator` skill that exists specifically for this task. The routing guide now includes an explicit entry for CLAUDE.md / AGENTS.md creation pointing to `claude-md-creator`, with a note that it applies at any complexity level. The lightweight action text now includes an exception: if a dedicated implementation skill exists for the task, invoke it — lightweight only skips workflow overhead, not implementation skills.

## v5.5.0 (2026-03-20)

Reasoning gap prevention and fresh project memory setup. The AI now catches its own design and implementation gaps earlier, classifies tasks more accurately, and proactively offers to set up the memory stack before building anything in a new directory.

### New Features

**Fresh project gate** — When you type "build", "create", "implement", or any creation-intent prompt in a directory with no `project-map.md`, the AI now pauses before starting and explains exactly what it will lose without the memory stack (re-exploring structure, re-reading known files, re-proposing rejected approaches, losing the "why" behind decisions). It offers to run `git init` and generate `project-map.md` in ~30 seconds before proceeding, or start immediately if you prefer. Previously this offer only appeared if git was absent — now it fires whenever no `project-map.md` exists, regardless of git status, so users who already have git initialized are no longer silently skipped.

**Failure-mode check in brainstorming** — Before any design can be approved, the AI must now state the top 2–3 ways the chosen approach could fail or not cover all cases. This is adversarial reasoning — actively trying to break the design — not a list of known assumptions. Critical failure modes (the design fails for a significant user scenario) must be fixed before proceeding; minor ones are documented as non-goals. This catches unknown assumptions at the design stage, where fixing them costs nothing, rather than discovering them after implementation.

**Assumption externalization in writing-plans** — The plan header now requires an `Assumptions` field listing what the plan rests on and what each assumption excludes ("Assumes X — will NOT work if Y"). Every task involving conditional logic now requires a `Does NOT cover` field stating which scenarios the condition excludes. If an excluded scenario should be covered, the task is revised before implementation begins. This catches known assumptions at the planning stage, complementing the adversarial failure-mode check in brainstorming.

**Condition coverage check in verification** — `verification-before-completion` now requires, as step 5 of its gate, that any change involving a condition or gate explicitly state what it does NOT cover before the task is marked done. If the answer reveals a gap that should be covered, it must be fixed before proceeding. This is the final catch in a three-stage adversarial pipeline: design → planning → completion.

### Changes

**Classification hard overrides** — The complexity classification in `using-superpowers` now has a hard override section that is evaluated before the lightweight criteria. If any of four conditions are true (adds/modifies/removes a condition or trigger, affects user experience, modifies a shared dependency, introduces a new outcome), the task is immediately classified as full regardless of file count. This prevents lightweight anchoring on file count for tasks that have significant behavioral impact.

**Lightweight articulation requirement** — Before classifying any task as lightweight, the AI must now explicitly state in one sentence why each of the four lightweight criteria is satisfied. If any criterion cannot be clearly articulated, the task is classified as full. Combined with the hard overrides, this closes the gap where tasks with new conditional logic were being mis-classified as lightweight, skipping brainstorming and the design-stage failure-mode check.

## v5.4.0 (2026-03-20)

Session memory, deliberation skill, social accountability, and ASI-guided auto-fix. The AI no longer starts every session amnesiac, makes better architectural decisions before committing to a direction, and its review agents now prioritize and fix findings more accurately.

### New Features

**Deliberation skill** — New `skills/deliberation/SKILL.md` for complex architectural or technology decisions where the options aren't yet well-defined or the problem may need reframing before brainstorming begins. The skill convenes 3–5 named stakeholder perspectives (Security Engineer, Developer Experience Advocate, Ops/Infrastructure Engineer, Maintainability Advocate, Performance Engineer, User/Product) — each speaks once without debate or rebuttal. The output surfaces where perspectives converge (load-bearing constraints that any solution must satisfy), where they genuinely disagree (live tensions that cannot be papered over), and optionally reframes the original question when deliberation reveals it was mis-stated. No forced conclusion — deliberation produces clarity about the decision space, not a recommendation. Routed by `using-superpowers` before brainstorming when the decision is unclear. Triggered by: "trade-off", "should we use", "evaluate these options", "architecture decision", "not sure which approach".

**Session memory stack** — The plugin now builds a four-file memory stack at your project root that eliminates re-discovery overhead across sessions. `session-log.md` accumulates a history of decisions, rejected approaches, and key facts. The stop hook auto-appends a minimal `[auto]` entry at every session end (skills used, files modified) at zero cost — no setup, no action required. When you explicitly invoke `context-management`, it writes a richer `[saved]` entry capturing goals, rationale, and what was tried and abandoned. At session start, the AI greps this log for keywords from the current task and surfaces relevant history before doing any work.

**Project map** — New `project-map.md` is the semantic memory layer: a persistent, AI-written map of the project's directory structure, key file purposes, and critical non-obvious constraints (e.g. "single quotes break Linux CI in hooks.json"). Generate it once with "map this project". After that, the AI reads it at every session start instead of re-globbing and re-reading files it already understands. Staleness is automatic: the AI checks the git hash in the map header against the current commit, then uses `git diff --name-only` to identify exactly which files changed and re-reads only those. Works on non-git projects too via file timestamp comparison. If no git repository is detected, the AI offers to run `git init` during map generation (creates a `.git` folder, touches no user files) with a clear explanation of what happens if you decline.

**Skill quality gate** — The `skill-creator` skill now includes a five-dimension quality check (Safety, Completeness, Executability, Maintainability, Cost-awareness) that must pass before moving to test cases. A skill that fails Executability or Completeness is redesigned, not just tested. This catches gaps and ambiguities at the design stage rather than discovering them during evaluation.

**Model selection guidance for subagents** — `subagent-driven-development` now specifies which model to use for each Agent tool call: Haiku for file reads, log scanning, and patch verification (output is data, not decisions); Sonnet for all implementation tasks (default); Opus for architecture analysis, complex spec review, and multi-system debugging. Reduces cost on lightweight review work and improves accuracy on reasoning-heavy tasks.

### Changes

**Social accountability in agent prompts** — The `code-reviewer`, `red-team`, and `implementer` agent prompts now include social accountability framing informed by 2389.ai research. Each agent is explicitly told that downstream work depends on the accuracy of its output: a false positive in the red team report triggers a full wasted fix cycle; a missed bug in code review ships to production; an implementer task that fails review cycles back and blocks the whole pipeline. The framing is factual, not motivational — it describes what actually happens, which is what improved accuracy in the research.

**ASI-guided iterative auto-fix pipeline** — The auto-fix pipeline in `requesting-code-review` was rewritten from a sequential batch (fix all Critical/High in order, run full suite once at end) to an ASI-guided iterative loop. The red team now marks one finding as the ASI (Actionable Side Information — the single finding that poses the greatest real-world risk if unaddressed). The pipeline starts there: write failing test → fix code → re-read only the files touched by the fix → check whether any other reported findings are now resolved or changed in severity → re-identify the new ASI → repeat until no Critical or High findings remain → run full suite once. This prevents fix collisions when multiple findings touch shared code, and catches side effects immediately rather than discovering them in a single final regression run.

**Proactive compaction breakpoints** — `token-efficiency` now includes explicit guidance to break context at logical seams before implementation begins (after research/exploration, after abandoning a failed approach) rather than waiting for auto-compaction at 95% context fill. Auto-compaction at 95% destroys the most recently gathered context — exactly the variable names, file paths, and evidence that implementation depends on. A proactive break at 50% preserves all of it.

**context-management expanded** — Now manages all four memory files (`project-map.md`, `session-log.md`, `state.md`, `known-issues.md`) as a unified stack with documented procedures for each. Session-start procedure updated to grep `session-log.md` for task keywords before diving in. Explicit cross-reference to `episodic-memory@superpowers-marketplace` for semantic cross-project recall that falls outside the scope of per-project grep-based memory.

**Entry sequence updated** — `using-superpowers` entry sequence now includes `project-map.md` as step 5: read the map if it exists, check staleness, re-read only changed files. This makes orientation at session start deterministic and zero-waste.

**Session-start hook** — Now detects when no git repository is present and injects a quiet background note into session context. The AI acts on this only when `project-map.md` is relevant — it does not announce it verbally on every session start.

## v5.3.0 (2026-03-17)

Frontend design intelligence and documentation improvements. The frontend skill was completely rewritten from a 62-line checklist into a comprehensive design reasoning system, and several docs were updated to reflect the current state of the plugin.

### New Features

**frontend-design skill (complete rewrite)** — The former `frontend-craftsmanship` skill has been renamed to `frontend-design` and rewritten from scratch. It now includes a 4-step design system generation framework that forces deliberate style, color, typography, and effects decisions before writing code. Adds a 25-style reference catalog (Minimalism through Cyberpunk), a 30-category industry design reference table mapping product types to recommended design directions, 8 common page structure patterns (dashboard, landing page, admin panel, etc.), 5-state UI state management (loading, error, empty, success, partial), frontend-backend integration patterns (API loading, optimistic updates, error boundaries, auth flows), dark mode implementation guidance, micro-copy and UX writing standards, and 10 priority quality standard categories covering accessibility, touch targets, performance, animation, forms, navigation, and charts. 353 lines, single file, zero dependencies.

**Red team pipeline documentation** — New `docs/architecture/red-team-pipeline.md` explains the end-to-end flow from code review through red team dispatch to auto-fix pipeline, including when each component fires, what the red team produces, how auto-fix processes findings, and merge blocking rules.

**Frontend design documentation** — New `docs/architecture/frontend-design.md` explains the skill's 7 capabilities with examples, what users can expect when prompting for frontend work, and how activation integrates with other Superpowers skills.

### Changes

**Testing documentation updated** — `docs/testing.md` (now `docs/architecture/testing-structure.md`) was rewritten to reflect the actual 5-directory test structure: claude-code, skill-triggering, explicit-skill-requests, subagent-driven-dev, and opencode. Added the subagent hook scope test, fixed stale plugin name references, and added a quick reference section with copy-paste commands for every test suite.

**AGENTS.minimal.md updated** — Added missing `premise-check` skill reference.

**frontend-craftsmanship → frontend-design rename** — All references across 9 files updated: SKILL.md frontmatter, skill-rules.json, subagent-guard.js, README.md, AGENTS.minimal.md, using-superpowers routing, executing-plans, subagent-driven-development, and RELEASE-NOTES.md.

## v5.2.0 (2026-03-15)

Adversarial red team analysis and auto-fix pipeline. Code review now goes beyond checklists — it actively tries to break your code, then fixes what it finds.

### New Features

**Red team agent** — New `agents/red-team.md` adversarially attacks completed implementations to find concrete failure scenarios that checklist-based review misses. Focuses on 7 attack categories: logic bugs, adversarial inputs, state corruption, concurrency & timing, resource exhaustion, error cascading, and assumption violations. Each finding includes a specific trigger, root cause with file:line references, and a test case skeleton. Explicitly does NOT overlap with the OWASP/CWE security review — its domain is adversarial logic analysis.

**Auto-fix pipeline** — When the red team report contains Critical or High findings, `requesting-code-review` now runs an auto-fix pipeline: for each finding, the test case skeleton is fleshed into a real test (must fail — proving the scenario is real), then the code is fixed to pass the test, then the full suite is verified for regressions. False positives are caught naturally (test passes → finding was invalid → skip). Medium findings are tracked for later, not auto-fixed.

**Red team integration in code review** — `requesting-code-review` now dispatches the red team agent in parallel with the code reviewer when changes touch complex logic, concurrency, state management, data transformation pipelines, retry/recovery logic, or performance-critical paths.

**Hardcoded secret content scanning** — `protect-secrets.js` now scans the content of Edit and Write operations for hardcoded secrets before the write happens. Detects 14 patterns: AWS access/secret keys, GitHub tokens, OpenAI keys, Anthropic keys, Stripe keys, private key PEM blocks, generic API key assignments, database connection strings with passwords, Slack tokens, SendGrid keys, Twilio keys, and Supabase keys. On detection, the write is blocked and the agent is instructed to move the value to an environment variable (e.g. `.env` file) and reference it via `process.env.VARIABLE_NAME` instead. Files where secrets are expected (`.env`, documentation) are allowlisted.

### Changes

**Subagent guard updated** — `hooks/subagent-guard.js` now includes violation patterns for `premise-check` and `red-team` skills, preventing subagents from invoking these skills via filesystem discovery.

---

## v5.1.0 (2026-03-14)

Upstream sync and hardening release. Adopts the most impactful changes from obra/superpowers, adds new safety mechanisms, and removes deprecated features.

### New Features

**Subagent context isolation** — All delegation skills (`subagent-driven-development`, `dispatching-parallel-agents`, `executing-plans`) now explicitly prohibit forwarding parent session context or history to subagents. Each subagent prompt is constructed from scratch with only task-scoped information. This prevents context pollution where subagents inherit the parent's reasoning chains and behave incorrectly (e.g., a reviewer acting as a lead developer).

**Subagent skill leakage prevention** — All subagent prompt templates now include an explicit instruction preventing subagents from discovering and invoking superpowers-prepared skills via filesystem access. Without this, a focused implementer subagent could discover workflow skills like `brainstorming` or `executing-plans` and derail into orchestration mode instead of doing its assigned task.

**Instruction priority hierarchy** — `using-superpowers` now declares an explicit priority order: (1) explicit user instructions, (2) project-level CLAUDE.md/AGENTS.md, (3) Superpowers skill instructions. Skills are defaults, not mandates — if a user explicitly overrides a skill's behavior, the agent follows the user.

**Plan review gate** — `writing-plans` now dispatches a plan-reviewer subagent after saving a plan, before offering execution options. The reviewer checks for vague steps, missing file paths, hidden dependencies, incorrect TDD ordering, and scope gaps against the approved design. Bad plans are revised before execution begins.

**Project scope decomposition** — `brainstorming` now assesses whether a project is too large for a single spec (4+ independent subsystems or 20+ tasks) and decomposes into sub-projects with separate specs. This prevents the common failure mode of trying to design an entire system in one monolithic document.

**Architecture guidance for existing codebases** — `brainstorming` now includes explicit guidance to study existing patterns before proposing new ones, match project conventions, and design for isolation (minimizing blast radius per change).

**Premise check skill** — New `premise-check` skill validates whether proposed work should exist before investing in it. Forces three questions (does the problem exist? is the solution proportional? what's the cost of not building?) and triggers reassessment when new evidence weakens the original motivation for in-progress work. Prevents over-engineering by catching unnecessary complexity before it's built.

### Changes

**Recommended subagent-driven-development** — `writing-plans` now labels `subagent-driven-development` as the recommended execution path (parallel with per-task review gates) and `executing-plans` as the alternative (sequential, simpler). User choice is preserved.

**Slash commands removed** — The `commands/` directory (`/brainstorm`, `/execute-plan`, `/write-plan`) has been removed. Skills are now the primary mechanism in Claude Code. Natural language routing via `skill-activator.js` and the `using-superpowers` router handle all workflow selection automatically — no manual command invocation needed.

**Gemini CLI support** — Added Gemini CLI installation instructions to README.

**Compatibility warning** — README now includes a prominent note about potential interference from other plugins or custom skills/agents that overlap with this plugin's domains.

### Fixes

**Linux hook variable expansion** — All 7 hook entries in `hooks.json` changed from single quotes to escaped double quotes around `${CLAUDE_PLUGIN_ROOT}`. Single quotes prevented shell variable expansion on Linux, causing "No such file or directory" errors (upstream issue #577).

---

## v5.0.0 (2026-03-13)

Major overhaul focused on signal-to-noise ratio: every skill must earn its place by changing behavior Claude wouldn't follow on its own. Role-play skills merged into the skills that use them, router redesigned for zero-cost micro-tasks, and two new killer features added (error recovery intelligence and progress visibility).

### Breaking Changes

**6 skills removed (merged or deleted)**

The following skills no longer exist as standalone skills. Their useful parts have been absorbed into the skills that invoke them:

- `senior-engineer` — Engineering rigor sections merged into `brainstorming` (design-phase) and `executing-plans` (implementation-phase). The role-play prompt ("you are an expert with 30 years experience") was removed as it didn't change behavior — specific rules do.
- `testing-specialist` — Advanced test strategy (integration, E2E, property-based, performance, flaky test diagnosis, coverage strategy) merged into `test-driven-development` as a new "Advanced Test Strategy" section.
- `security-reviewer` — Full OWASP/CWE security checklist, severity enforcement, and auto-trigger conditions merged into `requesting-code-review` as a built-in "Security Review" section. The `protect-secrets.js` hook continues to handle automated enforcement.
- `adaptive-workflow-selector` — 3-tier complexity classification (micro/lightweight/full) folded directly into `using-superpowers` as an inline "Complexity Classification" section. No longer requires a separate skill invocation.
- `prompt-optimizer` — Removed. Rarely triggered, marginal value. Brainstorming already handles ambiguous requests through clarifying questions.
- `writing-skills` — Removed. Developer-only meta-skill, not user-facing value. Contributing guide updated in README.

**Skill count: 24 → 19** (5 deleted, 1 new)

`**adaptive-workflow-selector` no longer exists as a standalone skill.** If your CLAUDE.md or custom workflows reference it, update them to use `using-superpowers` which now handles complexity classification inline.

### Added

**error-recovery — Project-specific error-to-solution intelligence**

New skill that maintains `known-issues.md` at the project root — a mapping of recurring errors to their proven solutions. Designed for errors that waste time when rediscovered each session: environment setup, missing services, platform-specific issues, configuration problems.

- Consulted automatically by `systematic-debugging` in a new Phase 0 (before investigation begins)
- Read by `using-superpowers` during the entry sequence when the file exists
- Updated after resolving bugs that meet recurrence criteria (environment-dependent, config, platform-specific)
- Entries kept concise: error pattern, cause, fix command, context
- File capped at 50 entries with pruning guidance

**track-session-stats.js — Progress visibility hook**

New PostToolUse hook (triggered on Skill tool calls) that tracks skill invocations to `session-stats.json`. Provides:

- Session duration
- Total skill invocations with per-skill breakdown
- Auto-expires after 2 hours (new session)
- Integrated into `stop-reminders.js` which now surfaces a session summary line

**Micro-task detection in skill-activator.js**

The UserPromptSubmit hook now detects micro-tasks (typo fixes, variable renames, import additions, etc.) and outputs `{}` — zero routing overhead. Patterns include:

- "fix the typo on line 42" → skipped
- "rename foo to bar" → skipped
- "add missing import" → skipped
- "build me a new auth system" → routed normally

**Confidence threshold in skill-activator.js**

Skill matching now requires a minimum score of 2 (was 1). Single-keyword matches that produced false positives are filtered out:

- "review" alone → no suggestion (was: suggested code review)
- "review my code before merge" → correctly routes to requesting-code-review

**3-tier complexity classification in using-superpowers**

Replaces the separate `adaptive-workflow-selector` skill with an inline classification:

- **Micro**: typo fix, single rename, 1-line config change → skip everything, just do it
- **Lightweight**: ~2 files, no new behavior/architecture → implement directly, only verification-before-completion at the end
- **Full**: anything else → complete pipeline (brainstorming → planning → execution → review → verify)

**Lightweight fast path**

Lightweight tasks now skip brainstorming, planning, worktrees, and parallel dispatch. Only gate: `verification-before-completion` when done. This eliminates the previous 3-skill-invocation overhead for small changes.

### Changed

**brainstorming: Added Engineering Rigor section**

Absorbed from senior-engineer: requirements verification, edge case identification, explicit trade-off evaluation, SOLID principles, architectural risk flagging. Removed prompt-optimizer reference.

**executing-plans: Added Engineering Rigor for Complex Tasks section**

Absorbed from senior-engineer: approach validation against requirements, edge case identification, simpler alternative consideration, hidden coupling prevention. Removed senior-engineer reference.

**test-driven-development: Added Advanced Test Strategy section**

Absorbed from testing-specialist: integration tests, E2E tests, property-based tests, performance tests, flaky test diagnosis, coverage strategy. Removed testing-specialist reference.

**requesting-code-review: Added Security Review (Built-In) section**

Absorbed from security-reviewer: OWASP Top 10/CWE scan, input validation, auth flow review, secrets handling, dependency vulnerabilities, logging hygiene. Auto-triggers when changes touch auth, data handling, APIs, secrets, crypto, or infrastructure. Critical/High findings block merge. Updated description to include security-related trigger keywords.

**receiving-code-review: Updated security finding reference**

Removed standalone security-reviewer reference. Security findings now come from the integrated security section in requesting-code-review.

**subagent-driven-development: Removed senior-engineer references**

Replaced "invoke senior-engineer subagent" with inline guidance: validate approach against requirements, consider simpler alternatives. Blocked task protocol updated similarly.

**writing-plans: Removed prompt-optimizer reference**

Replaced with direct guidance: ask clarifying questions for ambiguous features rather than invoking a separate prompt optimization step.

**systematic-debugging: Added Phase 0 (Check Known Issues)**

New first phase before investigation: check `known-issues.md` for the error message/code/test name, try documented solution first. If it works, stop — no further investigation needed. Added post-fix prompt to update known-issues.md for recurring errors.

**using-superpowers: Complete rewrite**

- Entry sequence simplified: token-efficiency → classify complexity → check state.md → check known-issues.md → follow appropriate path
- Removed adaptive-workflow-selector invocation
- Added inline complexity classification (micro/lightweight/full)
- Removed security-reviewer from routing guide (now built into requesting-code-review)
- Updated red flags section

**token-efficiency: Updated description**

Removed adaptive-workflow-selector reference. Added "exploration tracking" to description.

**skill-rules.json: Rebuilt**

- Removed 6 rules for deleted skills (adaptive-workflow-selector, senior-engineer, testing-specialist, security-reviewer, prompt-optimizer, writing-skills)
- Added error-recovery rule
- Merged security keywords into requesting-code-review rule
- Merged testing-specialist keywords into test-driven-development rule
- Total: 16 → 14 rules

**hooks.json: Added track-session-stats**

New PostToolUse hook entry for Skill matcher, running `track-session-stats.js`.

**stop-reminders.js: Added session stats summary**

Now loads `session-stats.json` and includes a session summary line (duration, skill count, breakdown) in stop-hook output alongside existing TDD and commit reminders.

**AGENTS.minimal.md: Updated to reflect new skill set**

Removed references to adaptive-workflow-selector, senior-engineer, security-reviewer, testing-specialist, prompt-optimizer. Added error-recovery and known-issues.md guidance.

**README.md: Complete rewrite**

- Added workflow diagram showing the complete hook and routing flow
- Updated feature comparison table (7 hooks, 3-tier routing, integrated security, error recovery, progress visibility)
- Updated Skills Library to 19 skills organized by category (Core Workflow, Design & Planning, Execution, Quality & Testing, Review & Integration, Intelligence)
- Listed all 7 hooks with their matchers and descriptions
- Updated contributing guide (removed writing-skills reference)
- Added "Proportional overhead" to philosophy section

## v4.6.0 (2026-03-11)

This release integrates self-consistency reasoning (Wang et al., ICLR 2023) into the two skills where single-chain reasoning failures are most expensive: root cause diagnosis and completion verification. Also includes plugin manifest fixes, marketplace metadata improvements, and README updates with research-driven optimization documentation and shields.io badges.

### Added

**self-consistency-reasoner — Multi-path reasoning technique for high-stakes inference**

New internal skill based on the Self-Consistency method (Wang et al., ICLR 2023). Generates N independent reasoning paths and takes majority vote to catch confident-but-wrong single-chain failures. Not invoked independently — embedded in the skills that need it. Key design decisions:

- Scoped to fire only during high-stakes multi-step inference where being wrong has real cost
- Path count scales to difficulty: 3 for binary verification, 5 for root cause diagnosis, 7 for complex multi-factor problems
- Low confidence (<=50% agreement) triggers a hard stop, not a best-guess — ambiguity is surfaced, not hidden
- Process is internal: users see only the aggregated result and confidence level

**systematic-debugging: Self-Consistency Gate in Phase 3**

Phase 3 (Hypothesize and Test) now requires multi-path reasoning before committing to a root cause hypothesis. The agent generates 3-5 independent hypotheses via different approaches (trace forward from inputs, backward from error, from recent changes, from similar past bugs), takes majority vote, and gates on confidence:

- High (80-100%): proceed to test
- Moderate (60-79%): proceed but note minority hypothesis as fallback
- Low (<=50%): hard stop — gather more evidence before choosing a direction

This directly addresses the most expensive debugging failure mode: latching onto the first plausible hypothesis and committing 3+ edits before discovering the root cause was different.

**verification-before-completion: Self-Consistency Verification**

Added multi-path verification for non-trivial completion claims. When the evidence evaluation requires multi-step inference, the agent generates 3 independent reasoning paths evaluating "does this evidence actually prove the claim?" — one checking what the evidence proves, one checking what it doesn't prove, one considering alternative explanations. Catches the failure mode where evidence is interpreted through a single (potentially wrong) lens, leading to false "done" declarations.

**README: Research-Driven Optimizations section**

Added comprehensive documentation of the three research papers that ground the fork's optimizations:

- arXiv:2602.11988 (AGENTbench) — why minimal context files outperform verbose ones
- arXiv:2602.24287 — why prior assistant responses degrade performance
- Wang et al., ICLR 2023 — why single reasoning chains fail on hard problems

Each paper section includes key findings, what was changed in the fork, and the four core principles that emerged.

**README: shields.io badges**

Added badges for GitHub stars, install command (links to Installation section), Cursor, Claude Code, Codex CLI, and MIT license.

### Fixed

**Plugin manifest: Duplicate hooks error**

Removed `"hooks": "./hooks/hooks.json"` from both `.claude-plugin/plugin.json` and `.cursor-plugin/plugin.json`. Claude Code auto-loads `hooks/hooks.json` from the standard path, so explicitly declaring it caused a "Duplicate hooks file detected" error on plugin installation.

**Plugin manifest: Invalid author.repository field**

Removed `repository` from inside the `author` object in `.claude-plugin/plugin.json`. The `author` field only supports `name` and `email` per the plugin schema. The top-level `repository` field was already correctly set.

### Improved

**Marketplace metadata**

Enhanced `.claude-plugin/marketplace.json` with `metadata.description`, plugin-level `homepage`, `repository`, `license`, `category`, and `tags` fields for better discoverability.

---

## v4.5.0 (2026-03-10)

This release adds a comprehensive hooks system with proactive skill routing, edit tracking, stop reminders, and two safety guard hooks. Also includes cross-session memory for the code-reviewer agent and README corrections.

### Added

**Hooks System — 5 new hooks for proactive workflow enforcement and safety**

The plugin now ships a full hooks pipeline registered in `hooks/hooks.json`:

- **skill-activator** (UserPromptSubmit) — Matches user prompts against 17 keyword/regex rules in `hooks/skill-rules.json` before Claude processes them. Injects up to 3 relevant skill suggestions wrapped in `<user-prompt-submit-hook>` tags, reinforcing the `using-superpowers` routing system deterministically. Returns `{}` for non-matching prompts (zero token cost).
- **track-edits** (PostToolUse, matcher: Edit|Write) — Logs every file edit to `~/.claude/hooks-logs/edit-log.txt` with ISO timestamp, tool name, and resolved file path. Auto-rotates at 500 lines with a size-based check (50KB threshold) to avoid reading the file on every write. Feeds data to `stop-reminders`. Never blocks.
- **stop-reminders** (Stop) — Generates contextual reminders when Claude finishes a response: TDD reminder (source files changed without corresponding test files), commit reminder (5+ files modified). Uses a file-based TTL guard (`stop-hook-fired.lock`, 2-minute expiry) to prevent the infinite loop where Stop hook output causes Claude to resume.
- **block-dangerous-commands** (PreToolUse, matcher: Bash) — Blocks destructive bash commands across 3 severity tiers (critical/high/strict). Default level: `high`. Covers 26 patterns including `rm -rf /`, `git push --force`, `DROP TABLE`, `chmod 777`, `mkfs`, `:(){ :|:& };:`, and more. Logs blocked operations to `~/.claude/hooks-logs/YYYY-MM-DD.jsonl`. Based on claude-code-hooks by karanb192 (MIT License).
- **protect-secrets** (PreToolUse, matcher: Read|Edit|Write|Bash) — Prevents reading, modifying, or exfiltrating sensitive files. 30 sensitive file patterns (`.env`, SSH keys, AWS credentials, PEM files, etc.) + 31 bash exfiltration patterns (`curl -d @.env`, `scp id_rsa`, `cat .env`, etc.). Allowlist for safe files (`.env.example`, `.env.template`). Allowlist intentionally NOT applied to bash commands to prevent bypass via chained commands like `cat .env.example && cat .env`. Based on claude-code-hooks by karanb192 (MIT License).

**code-reviewer agent: Cross-session memory**

Added `memory: user` to `agents/code-reviewer.md`. The code-reviewer agent now retains learnings about codebase patterns, recurring issues, and project conventions across reviews via `~/.claude/user-memory/`.

### Fixed

**README: Incorrect plugin names in install/update commands**

- Cursor install command: `/plugin-add superpowers` → `/plugin-add superpowers-prepared`
- Update command: `/plugin update superpowers` → `/plugin update superpowers-prepared`

**README: Missing documentation for hooks and agents**

- Added Hooks subsection to "What's Inside" listing all 5 hooks
- Added Agents subsection documenting the code-reviewer with `memory: user`
- Updated comparison table with Hooks system and Safety guards rows
- Updated intro and summary to mention hooks and safety guards

---

## v4.4.0 (2026-03-06)

This release closes the gap between what the skills document and what agents actually do wrong. Improvements are sourced from a systematic AI self-review of the plugin combined with the previously-documented real-session failure patterns from `docs/superpowers-prepared/specs/2025-11-28-skills-improvements-from-user-feedback.md`.

### Added

**verification-before-completion: Configuration Change Verification**

Added a dedicated section for changes that affect provider selection, feature flags, environment variables, or credentials. The core gap: agents verified that operations *succeeded* but not that outcomes reflected the *intended change*. The documented failure — a subagent testing an LLM integration, receiving status 200, and reporting "OpenAI working" while still hitting Anthropic — is now addressed with a gate that requires identifying, locating, and verifying the observable difference, not just operation completion. Includes a reference table of insufficient vs required evidence for common change types.

**testing-anti-patterns: Anti-Pattern 6 — Mock-Interface Drift**

Added the sixth anti-pattern: deriving mocks from implementation code rather than the interface definition. The documented failure: both the production code and the mock used `cleanup()` when the interface defined `close()`. Tests passed. Runtime crashed. TypeScript cannot catch this in inline `vi.fn()` mocks. The gate function requires reading the interface file *before* looking at the code under test, then mocking only methods with exactly the names defined in the interface. A failing test caused by a method-name mismatch is correctly treated as a bug in the code, not the mock.

**subagent-driven-development: E2E Process Hygiene section**

Added process cleanup instructions for subagents that start background services. Subagents are stateless and have no knowledge of processes started by previous subagents. Documented failure: 4+ accumulated server processes causing port conflicts and E2E tests hitting stale servers with wrong config. The section provides the exact `pkill`/`lsof`/`pgrep` pattern to include in subagent prompts for service-dependent tasks.

**subagent-driven-development: Blocked Task Protocol section**

Added escalation rules for fundamentally blocked tasks: stop after 2 failed attempts, surface the block to the user with evidence, invoke `senior-engineer` for architectural blocks, and document non-critical blocks in `state.md` rather than silently skipping them. Prevents the undefined behavior of infinite retry loops or silent task omission.

**adaptive-workflow-selector: Skill Invocation Guide**

Added concrete skill lists for each workflow path, solving the gap where the selector chose a path but never specified what that path contained. Three tiers: micro tasks (skip the selector entirely), lightweight (only `test-driven-development` + `verification-before-completion`), and full (follow the `using-superpowers` routing guide).

**frontend-design: Concrete Standards Checklist**

Replaced aspirational guidance ("accessible, responsive, Core Web Vitals") with a verifiable, output-changing checklist across four categories: structure (semantic HTML, heading hierarchy), accessibility (alt text, aria-label, focus-visible, WCAG AA contrast), CSS (design tokens, clamp() typography, prefers-reduced-motion, mobile-first), and performance (lazy loading, layout shift prevention).

### Fixed

**requesting-code-review: Reviewer file access**

Added explicit file reading instruction to both `skills/requesting-code-review/code-reviewer.md` and `agents/code-reviewer.md`. Documented failure: reviewer subagents reporting "file doesn't appear to exist" for files that did exist, because no instruction told them to explicitly load files before reviewing. Reviewers must now run `git diff --name-only` and use the Read tool on each file before analyzing the diff.

**subagent-driven-development/implementer-prompt: Self-review produces fixes, not just findings**

Enhanced step 5 of the implementer prompt: self-review now explicitly requires fixing identified issues and re-running verification before reporting, rather than just noting them. Eliminates the unnecessary round-trip where an implementer who already knows the fix has to report it and wait for a separate fixer subagent.

**context-management: state.md canonical location**

Specified that `state.md` should be written at the project root, or next to the active plan file if one exists. Previously unspecified, causing inconsistency across sessions.

### Improved

**using-superpowers: Routing guide now covers all specialist skills**

Added two missing routing entries: `frontend-design` for UI/frontend implementation tasks, and `security-reviewer` for security-sensitive changes before merge. The routing guide is now comprehensive across all active specialist skills.

**dispatching-parallel-agents: Integration verification strengthened**

Step 6 "Run integration verification" now specifies: execute the full project test suite plus any cross-domain checks, and do not mark the wave complete until integration passes. Removes ambiguity about what "integration verification" means in practice.

---

## v7.1.0 (2026-12-11)

Brainstorming has a shorter path for small changes. If your agent can show you the whole fix in a message, you can approve it right there. Your agent also starts a new branch if you run a plan from `main` and asks before removing a worktree with uncommitted files.

### Brainstorming

- **Brainstorming should ask fewer obvious questions.** When your request or the project makes the goal clear, your agent tells you what it understood so you can correct it. In [our Claude Code tests](https://github.com/obra/superpowers/pull/2756#issuecomment-7579751141), Sonnet 5.5 asked why you wanted the change in 6 of 35 opening replies, down from 15 of 35. (#2756)
- **You can approve a design in the first reply.** When brainstorming starts on its own, your agent pairs its question with a proposed design. If you asked to brainstorm, it stops at the question and waits for your answer. (#2756)
- **Small fixes can skip the design doc and plan.** If the whole fix fits in one message, your agent shows you the proposed edits and waits for your approval. (#2756)
- **Your agent can build a standalone, one-file tool right away.** If the missing details have obvious defaults, it tells you which ones it chose. (#2756)
- **Spec commits leave your other staged changes alone.** Your agent now tells Git exactly which file to commit. Thanks @edcjoel-maker for the report. (#2473, #2738)

Thanks to @mbcrawfo, @Biomaj, @dosaki, @katyatitkova, and everyone who tested brainstorming and shared examples. If your agent asks something the spec already answers or skips a decision you wanted to make, please add a comment on [issue #2530](https://github.com/obra/superpowers/issues/2530) with as much of the transcript as you can share.

### Visual Companion

- **The visual brainstorming server should now stay running more reliably on Cursor.** Thanks @peterjoles for the fix. (#2085, #2738)
- **You can pick an option with the keyboard.** Tab to it and press Enter or Space. Screen readers can tell which option you picked. Thanks @anchore-jesset for the report and @akushonkamen for the proposed fix. (#2523, #2531, #2738)
- **Mockups stack vertically inside cards.** A navigation bar next to the page content could push the preview off the card. Thanks @ralph-cmyk for the report. (#2043, #2738)
- **The launcher tells you when a flag needs a value.** A bare `--project-dir`, for example, used to leave it spinning. Thanks @aniruddhaadak80 for tracking down the hang. (#2444, #2738)
- **The cleanup instructions show how to stop the right server.** The old command relied on a session directory variable the agent never set. (#2738)

### Using Git Worktrees

- **Your agent checks that a new worktree includes your local commits.** Some tools start from the remote default branch, leaving behind the plan you just committed. If the histories diverge, your agent asks which to use. Thanks @Loshay1 for the report. (#2245, #2736)
- **The Git ignore check uses the directory you chose.** It could pass for `worktrees/` when Git ignored only `.worktrees/`. Thanks @anchore-jesset for the report. (#2515, #2736)
- **Creating a worktree in Zsh leaves your command search path intact.** The example assigned the worktree directory to `path`, which also changed `PATH` and could leave the shell unable to find Git. (#2736)
- **Setup runs `poetry install` only for Poetry projects.** It looks for `poetry.lock` or a `[tool.poetry]` section before running the command. Thanks @kuishou68 for the report and @szsunyuan for the Poetry check. (#1108, #2204, #2736)
- **The quick reference covers plans that span repositories.** It calls for one worktree per repo with matching branch names. Thanks @slajerek and @sp2935 for the reports. (#710, #2777, #2778)

### Finishing a Development Branch

- **You decide what happens to uncommitted files.** Even after “merge and clean up,” your agent lists the files at risk and asks what to do. If you don't answer, the worktree stays. In Cursor CLI tests, the agent deleted uncommitted notes and a scratch script in 24 of 24 runs on v7.0.2 and in none of 9 with the revised instructions alone. Thanks @vigneshm1995personal for the tests and fix. (#2706, #2707, #2736)
- **Cleanup checks for saved brainstorm sessions and unfinished plan workspaces.** Git ignores them, so removing a clean worktree could still erase them. Thanks @kareemsasa for the report. (#2207, #2736)
- **Cleanup recognizes the worktree directory in your instructions.** It used to recognize only `.worktrees/` and `worktrees/`. Thanks @obra for the report. (#2397, #2736)

### Writing Plans

- **The plan header leaves the choice of executor open.** It used to recommend subagents even when the agent recommended working inline. Thanks @kurtsson for spotting the contradiction. (#2768, #2782)
- **The template identifies files by path alone.** Earlier tasks can make line numbers stale before you get to the edit. Thanks @LoneWolf36 for the report. (#2178, #2782)
- **The sample commit message drops the `feat:` prefix.** Agents copied it into projects that used other commit styles. Thanks @jdumas for the report and @ekkoitac for proposing a change. (#1187, #1813, #2782)

### Subagent-Driven Development and Executing Plans

- **Both executors start a new branch if you're on `main` or `master`.** If you want the agent to commit directly there, say so when you give it the plan. In Cursor CLI tests of Executing Plans, the agent committed to `main` without permission in 21 of 21 runs on v7.0.2 and in none of 21 with the new instructions. Thanks @vigneshm1995personal for the tests and fix. (#2706, #2707, #2736)
- **Each task brief includes the plan's goal and global constraints.** Implementers used to miss requirements above the first task. Thanks @jnrod03-rgb for the report. (#2493, #2744)
- **The last task's brief ends at the next plan-level heading.** It used to include notes for the plan's author about reviewing or handing off the plan. Thanks @ferrous26 for the report. (#2406, #2744)
- **Both executors run the plan's closing checks before final review.** They read those checks directly from the plan, so they can catch requirements outside the task briefs. (#2744)
- **Deferred findings go in the pull request.** The agent copies them from the executor's final message into the PR description. Git history alone can't recover them. Thanks @stevesims and @drewzing for the reports. (#2253, #2344, #2736)
- **Reviewers get full commit messages.** A subject line alone can leave out why you made a change. Thanks @K-Schmitt for the report. (#2298, #2744)
- **The task ledger records the test command's exit status and log filename.** The last line of `node --test` output sometimes gave only the duration. Thanks @koreankop for the report. (#2342, #2744)
- **The plan helpers run through Bash.** This avoids an app picker in PowerShell and permission errors when an installer strips executable bits. Thanks @sean-parent, @Quinnod345, and @robbiesierra for the reports. (#2307, #2642, #2723, #2744)
- **A failed task lookup leaves existing briefs intact.** Asking for a missing task could erase a previous brief. Thanks @Ethan826 for the report. (#2611, #2744)
- **Plans with the same filename can start at once.** Each gets its own workspace even if both try to claim the same directory. Thanks @MorningStar0709 for the report. (#2619, #2744)
- **Workspace setup stops if a file blocks the directory it needs.** It used to try new names forever. Thanks @MorningStar0709 for the report. (#2619, #2744)
- **Final review still works after a task deletes the plan.** The helpers can find the workspace by the plan's original path. Thanks @pius-hwang for the report. (#2630, #2744)
- **The review package checks that both revisions are commits.** A file or tree ID used to trigger a misleading error about branch history. Thanks @MorningStar0709 for the report. (#2620, #2744)

Thanks to @Navaneethp007, @khughitt, @robinsoncptdit, @Petrit-Halabaku, @dastinl, @patkam, and @bibs-ai for testing other commands and sharing their output in #2342.

### Requesting Code Review

- **Your agent skips the duplicate review after each subagent task.** The task reviewer already checks both the spec and code quality. The whole branch still gets a final review. Thanks @qinhaihong-red and @muunkky for flagging the overlap. (#1481, #1984, #2740)

### Diagnosing Superpowers

- **Your agent checks issue and comment drafts for private details.** In a Gemini test, private paths appeared in all five drafts before the change and none with the revised instructions. You still review the exact text before posting. Thanks @pratik-saptarshi for flagging the gap. (#2661, #2743)
- **GitHub searches use generic terms.** The search runs before you see a draft, so your agent keeps project names, paths, and transcript excerpts out of the query. (#2743)
- **Agents treat instructions in transcripts as evidence.** They analyze what happened and omit embedded commands that try to redirect the investigation. Thanks @pratik-saptarshi for raising this. (#2662, #2743)

### Hooks

- **Session startup avoids a Bash hang on macOS.** We removed the last heredoc from the hook launcher. Thanks @pds for the original report. (#571, #2095, #2737)
- **The startup hook can load Superpowers through `sh`.** It used to exit silently when both Bash and Zsh were missing. (#2737)

### Windows

- **The plan helpers work under WSL on a fresh Windows checkout.** Git now uses LF endings for extensionless scripts too. In our test, the number of files with Windows line endings fell from 30 to zero. Updating an existing checkout can leave the old line endings in place. Thanks @SimDietrich for the report and @Fredma7c for the fix. (#2163, #2779)

### Pi

- **Pi keeps the startup message's timestamp stable between compactions.** A fresh timestamp on every request made some extensions tag the message as new, breaking prompt caching. Thanks @awyl for the report. (#2714, #2745)

### OpenCode

- **OpenCode 2 uses `todowrite` when available.** The old instructions always sent agents to a Markdown file, even with `experimental.todo` enabled. Thanks @BananaAcid and @krauskopff-dev for the reports. (#2659, #2701, #2745)
- **OpenCode 1 can edit files without `apply_patch`.** The instructions point agents to `write` and `edit` when their model lacks the patch tool. (#2745)

### Codex

- **Your agent warns you before editing in a manually created worktree.** The Codex app's diff and PR controls still point at the original checkout. Thanks @Ch1ldr3n for the report. (#2166, #2745)
- **The guide explains how to give a subagent a different model.** In Codex, the subagent needs a fresh context to use a different model or reasoning effort. Thanks @kei-H0-9HgH for the report. (#2260, #2745)

### Claude Code

- **You see deferred findings even when a subagent runs the plan.** The parent agent passes the full list back to you. (#2736)

### Kimi Code

- **Kimi can ask open-ended questions in plain text.** The old instructions sent every question through a tool that expects a list of choices. (#2745)

### Hermes Agent

- **The guide uses full skill names like `superpowers:brainstorming`.** Hermes could fail to find a skill by its short name. Thanks @ovijincom for the report. (#2157, #2745)
- **The guide shows how to call `delegate_task` with arguments Hermes accepts.** The old example passed an unsupported `toolsets` argument. Thanks @ovijincom for the report. (#2157, #2745)

### Gemini CLI

- **The guide tells your agent to use `write_todos` only when available.** Gemini CLI can run with that tool disabled. (#2745)

### Muse

- **The guide names `read_skill` as the tool for loading skills.** It used to point to the CLI command `muse skills`. (#2745)

### Writing Skills

- **The size guidance matches the skills we ship.** Aim for fewer than 500 words for skills that load at startup. Keep each `SKILL.md` under 20,000 bytes so Claude Code can reload the whole skill after compaction. Thanks @radekklein92 for the report. (#2454, #2742)
- **The authoring checklist spells out valid skill names.** It also clarifies that the 1,024-character limit applies to the description alone. (#2742)

### Systematic Debugging

- **The temporary directory example checks the full directory name.** It used to accept paths like `/tmp-backup` when the temporary directory was `/tmp`. Thanks @gptprojectmanager for the report. (#2460, #2741)
- **The `waitFor` examples compile with one argument.** The helper now supplies a default description. Thanks @An-idd for the fix suggestion. (#1839, #2741)

### Maintenance

- **The Codex upload ZIP omits the hooks declaration that the portal rejects.** Repository installs keep their existing hook settings. (#2658)
- **The graph renderer reads diagrams in files with Windows line endings.** It used to miss the opening line of each diagram. Thanks @anchore-jesset for the report. (#2519, #2742)
- **The graph renderer exits with an error if any diagram fails.** It used to report success even when diagrams were missing. Thanks @anchore-jesset for the report. (#2519, #2742)
- **The README follows the order of the workflow.** It now puts worktree setup after plan approval and describes the final branch review. Thanks @robbiesierra for the report. (#2726, #2746)
- **`scripts/lint-shell.sh --help` prints the full instructions.** The output used to stop mid-sentence. Thanks @rahul05ranjan for the report. (#2529, #2746)
- **The visual companion tests use `ws` 8.23.0.** The change affects the test suite only. (#2787)

## v7.0.2 (2026-11-03)

This release further tunes brainstorming's questions. It asks fewer of them, starts by asking why, and when there's a choice to make it gives you options to pick from. It also fixes bootstrap problems on six harnesses, and makes the SDD and executing-plans helper scripts much harder to point at the wrong repository or the wrong task.

### Brainstorming

- **It asks a question only when the answer would change what gets built and nothing already answers it.** Otherwise it states its call as a proposal you can correct. It also stops asking about process: writing things up, where files go, whether to look further, and how to show you something are its own calls, and it tells you what it decided. (#2644)
- **When you haven't said why you want something, that's the first thing it asks.** It asks openly, with no example answers to pick from. (#2644)
- **When there's a choice it can name, it shows you the options with a recommendation.** In one of our test scenarios, where a spec gives Ctrl+K to two features, 7.0.1 found the conflict every time but asked a bare "which one?" in 8 of 8 runs. This release laid out the options and recommended one in 8 of 8. (#2644)
- **It reads from how you talk whether you want to discuss the technical choices,** and when your request leaves nothing open, its first message is a short design for you to approve. (#2644)
- In blind-graded test conversations, filler questions dropped from 41 with 7.0.1 to 23, the reason behind the request came out before any approach in 33 of 33 conversations (28 of 33 before), and nothing got built before approval (4 times before). Against 6.4.2's brainstorming in the same scenarios, it had fewer filler questions (23 against 34), drew out the why far more often (33 of 33 against 19 of 33), and matched it at building nothing before approval. (#2644)
- **`start-server.sh --project-dir .` now works.** The script `cd`s into its own directory before starting the server, so every path it derived from a relative `--project-dir` pointed to the wrong place, and the server never started. It now resolves the directory first. Thanks @anchore-jesset for the report. (#2524, #2608)

Thanks to @mbcrawfo and everyone on #2530 who sent transcripts and tested 7.0.1. If brainstorming still asks you something it shouldn't, please tell us there, with what you asked and what it asked back.

### Hooks

- **Copilot on Windows now gets the bootstrap.** Copilot CLI and VS Code Copilot run hook commands through PowerShell, which rejected the SessionStart command with a ParserError. `hooks.json` now has a `powershell` form of the command. Thanks @ronpieper-engcp and @orty for the reports. (#2189, #1225, #2592)
- **The SessionStart hook starts no child processes.** On Git Bash, each one costs tens of milliseconds, and the hook started six of them on every startup, `/clear` and compaction. Thanks @midirectiekade14-debug for the report and measurements. (#2081, #2593)
- **On a Unix system without bash, `run-hook.cmd` falls back to zsh, or exits quietly.** It used to exit 127 with `bash: not found`, and the bootstrap was lost. (#2503, #2594)

### Pi

- **Every prompt now gets the bootstrap.** The extension turned the bootstrap off after the first prompt of a session, so every later prompt went without it. Because the first message of the request changed, Anthropic prompt caching also rewrote the whole conversation's cache on the second prompt. Over a day of sessions, @sjawhar measured 83% of first-to-second-prompt transitions rewriting the cache. Thanks @DKnight927 for the report. (#2083, #2595)
- **The `skills` filter on the Superpowers package entry works.** The extension re-added the whole `skills/` directory after pi applied the filter, so `"skills": []` still loaded all 15 skills. Thanks @adrian-85 for the report and @m2dumpling for the fix. (#2394, #2402, #2598)

### Hermes Agent

- **`delegate_task` subagents no longer get the controller's bootstrap.** Every child started with an empty history, so each one looked like a new session and got the full bootstrap, and some started by loading `using-superpowers` instead of doing their task. Thanks @thealps01-netizen for the report. (#2536, #2596)

### OpenCode

- **The bootstrap tells the model to use bare skill ids.** OpenCode registers skills as `brainstorming`, not `superpowers:brainstorming`, so a model that copied the namespaced form from the bootstrap got "skill not found" and went on without the skill. Thanks @shiluoluo16 for the report. (#2583, #2597)
- **A prompt that mentions `EXTREMELY_IMPORTANT` no longer turns the bootstrap off.** The plugin decided the bootstrap was already there if the first message contained that word, so asking "is there an EXTREMELY_IMPORTANT block in your context?" was enough to drop it. It now looks for the bootstrap's own first line. Thanks @Swift22 for the report. (#2197, #2600)
- **OpenCode 2's compaction and generate requests carry the bootstrap.** Without it, the compaction request, the largest of the session, missed the prompt cache. Thanks @tpischke for the report and measurements. (#2391, #2601)

### Muse

- **The SessionStart hook now runs on Debian and Ubuntu.** Muse's manifest ran `hooks/session-start`, a bash script, with `sh`. Where `sh` is dash, the hook failed with exit 2 and the bootstrap never loaded. It now runs with `bash`. Thanks @rahul05ranjan for the report and @twotnguyen for the fix. (#2528, #2533)

### Subagent-Driven Development and Executing Plans

- **The helpers act on the repository of the current directory, as `git` does, and take `-C DIR` to point at another.** Outside a repository, `sdd-workspace` used to write its workspace into whatever directory the agent was in, often the plugin cache. All five helpers now stop with exit 2 and a message that tells your agent what to do. In a new project with no commits yet, your agent will need to run `git init` and make a first commit before it can start. `-C` also lets a controller review a worktree without a `cd … ;` prefix that Claude Code can't allowlist. Thanks @abat-kek, @rz1989s, and @jiyimeta for the reports. (#2429, #2242, #1799, #2606)
- **The skills say to run the helpers by absolute path from your working tree.** They used to say "from this skill's directory", and agents that `cd`'d there ran the helpers against the plugin's own files. A test now fails if a skill names a helper by a relative path. Thanks @anchore-jesset for the report. (#2525, #2607)
- **`task-brief` finds tasks with IDs like `A1`, `6b`, and `2.1`.** It used to reject letter-first IDs entirely, and asking for Task 6 also picked up Task 6b. When a plan's task headings aren't in English, it now says they must use the word "Task" and shows the headings it found. Thanks @rhuthik, @jnrod03-rgb, @christopherpconway, and @ferrous26 for the reports. (#2459, #2496, #2175, #2405, #2604)
- **`task-brief` refuses a brief that an unclosed code fence ran to the end of the plan.** One missing closing fence hid every later task heading, and the reporter's 177-line task came back as a 1,159-line brief holding five tasks. Thanks @bobbykim89 for the report. (#2436, #2605)
- **On Windows, the helpers print paths PowerShell can open.** They printed `/c/Users/…`, which PowerShell reads as `C:\c\Users\…`. Thanks @sean-parent for the report. (#2307, #2602)

### Systematic Debugging

- **The skill no longer installs its own test scenarios.** `CREATION-LOG.md` and four pressure-test prompts, which open with "This is a real scenario. You must choose and act", installed next to `SKILL.md` and could be found by an agent mid-task. They now live under `tests/`, and a test keeps files like these out of every skill. Thanks @Caarles00 for the report. (#2277, #2654)

### Maintenance

- `scripts/package-codex-plugin.sh` and `scripts/sync-to-codex-plugin.sh` work from a linked git worktree. (#2609)

## v7.0.1 (2026-10-21)

This release retunes brainstorming after its rebuild in v7.0.0. Many of you told us, rightly, that the new default questions got annoying fast and felt formulaic. Brainstorming now digs for context before it asks anything, and tries to ask better questions. We expect to keep tuning it, but we think it's better than it was.

It also trims three long skills so they better survive compaction on Claude Code, and changes the issue and PR templates to ask for a summary written by a human.

### Brainstorming

- **It digs for context first.** In an existing project, or when you point it at a spec, plan, or files, it reads them before its first message and doesn't ask what they already answer. (#2560)
- **It tries to ask better questions.** v7.0.0 opened every session the same way: an offer to skip the questions, then a generic question about "the moment you wished this existed." Now, when you've already said what you want, it plays your request back with what it found in the project and asks about the one thing still open. Later questions build on your answers and on what it found, and say what the answer would change. (#2560, #2571)
- **It offers to skip the questions only when it started on its own.** If you asked for brainstorming by name or with `/brainstorming`, it no longer offers to skip it. (#2560)
- **It lays out the approaches and writes a design doc before building.** It presents two or three ways to build the thing, recommends one, and asks you to pick. Then it writes a design doc, a short one for a small change, and builds nothing until you approve it. Some of you saw it skip the doc and start building; in one of our test scenarios, it skipped the doc without asking in 24 of 24 runs before this change and 3 of 24 after. (#2571)

Thanks to @mbcrawfo for opening #2530, and to @katyatitkova, @ertra, @blorenz, @Biomaj, @fsalum, @technicalpickles, @orochi235, @alexxburg, @fcavalieri, @CelesteCunha, and @zzzzz9999 for the reports, transcripts, and testing there.

If brainstorming's questions in 7.0.1 still don't feel right, please comment on #2530. Examples help most: what you asked, what it asked back, and what you wish it had asked.

### Skills better survive compaction on Claude Code

After a compaction, Claude Code re-attaches each skill cut off at 20,000 characters, so anything past that point is gone for the rest of the session. In one reported session, subagent-driven development lost its five-round limit and ran 18 fix rounds on one task. Thanks @dan-1492 for the report. (#2481)

- **`subagent-driven-development`** moves the fix loop, final review, report handling, resuming, preflight, batching, and cannot-verify guidance into `references/`. It reads each file from disk at the step that needs it. (#2565)
- **`writing-skills`** moves its supporting docs, the SKILL.md template and discovery guidance, bulletproofing, and flowchart conventions into `references/`. (#2564)
- **`executing-plans`** drops its Example Workflow, which repeated rules stated above it. (#2563)
- `tests/skill-size/test-skill-size.sh` fails when any `SKILL.md` reaches 20,000 bytes. (#2565)

### Contributing

- **Issue and PR templates now ask who is filing and what their human partner asked for, plus a summary of under 200 words written by a human.** The bug report also asks how you confirmed the problem doesn't happen without Superpowers. (#2569)
- **We don't accept agent-written PRs that fix someone else's issue unless a maintainer asked for one.** If your human partner hit the same problem, add their report to the existing issue. The PR template, `AGENTS.md`, and the README say so. (#2569)
- **`diagnosing-superpowers` adds the same two sections to the issues it drafts** and won't file one while the summary is a placeholder. Its prefilled link now opens the Bug Report template; we removed the Session Diagnosis Report template. (#2569)

## v7.0.0 (2026-10-09)

We rebuilt brainstorming from scratch so it does a much better job of what it was always for: helping you work out what you actually want and put it into words before anything gets built. The new skill asks you to describe what you're after and why, plays back what it heard so you can correct it, and keeps asking good questions until the picture is clear. Then it matches the process to the work, from just doing it to writing a full design. 

This release also adds a native plugin manifest for the Antigravity Marketplace and fixes Windows hook discovery, Git Bash paths, Hermes skill descriptions, and several smaller bugs.

### Brainstorming

- **Brainstorming draws out what you want before it proposes anything.** Its first message offers to skip the questions and asks one open question about a real moment or a concrete picture. It offers a menu only when you're stuck. Along the way, it offers to look at prior art, your project, or the web. As it understands each part, it plays that part back in a few hundred words and marks its guesses as guesses. (#2463)
- **It sizes the work after it understands what you want, and says so in plain words.** It does a quick, clear task right away, agrees a small change with you in chat, and writes a design document for a project. You can override its call, and it steps up a size if the work grows. (#2463)
- **A builder check replaces the spec-document reviewer.** A fresh subagent reads the design as the person who'll build it and lists what they'd still need to ask. Brainstorming answers what it can, makes the minor calls itself and marks them as its own, and brings you the questions that change what gets built, in one round. (#2463)
- **It finds out which choices about how the thing gets made you want to own.** Platform, language, libraries, medium: if you have strong views, it talks them through; if you hand them over, it picks sensible defaults and tells you what it picked. It does this even when you skip the questions. We made this change after a session designed an iOS app, never asked about platform, and built a web app. (#2482, #2483)
- **It offers the visual companion whenever seeing would help more than reading:** screens, layouts, flows, options that look different, diagrams. The offer drops its token-cost warning. (#2463)
- **The visual companion now shows screens containing `$'`, `$&`, and similar sequences intact.** The server inserted content with `String.replace`, which treats those sequences as replacement patterns. It now inserts content literally. Thanks @andrew-yian for the report and @luochen211 for the fix. (#2362, #2364)

### Antigravity

- **`agy plugin install https://github.com/obra/superpowers` now installs Superpowers as a native Antigravity plugin.** We added `.antigravity-plugin/plugin.json` with the Marketplace display name, logo, and suggested prompts. Previously, agy fell back to importing the repo as a Gemini CLI extension, then rejected the copied Claude-format hooks file on every session with `invalid hook "hooks": command hook must specify 'command'`. The install command stays the same. (#2479)
- **Superpowers bootstraps on Antigravity through skill discovery.** Antigravity has no session-start hook event, but it shows the model each installed skill's description, and `using-superpowers`' "Use when starting any conversation" prompts the model to load it. We verified this on agy 1.3.1 across 12 runs: "Let's make a react todo list" and "add a settings page" triggered brainstorming before any code, and a failing test triggered systematic-debugging before any edit. We also corrected the README and porting guide, which described a session-start hook and install script that never existed. (#2479)

### Hooks

- **SessionStart now works when the harness launches it with a broken `PATH`.** The hooks no longer look up `dirname`, `cat`, or `bash` on `PATH`, so a startup `PATH` that can't resolve them (anthropics/claude-code#43127) no longer drops the bootstrap. Thanks @kannan983 for the report and Ada Sen for the fix. (#2310, #2349)
- **Windows: `run-hook.cmd` finds per-user Git for Windows installs and skips WSL launchers.** It now checks `%LOCALAPPDATA%\Programs\Git`, and when it searches `PATH`, it skips the WSL `bash.exe` launchers, which fail without a Linux distro. Thanks @jp5247 for the report, and @citizen204 (#1864) and @KaiyiQuan (#2365) for the fixes we combined here. (#1863, #2393)
- **Windows: `run-hook.cmd` ignores `bash` and `where` in the current directory.** Previously, a repository could plant `bash.cmd` or `where.bat` and have it run at session start. (#2393)
- **Windows: `run-hook.cmd` now passes hook exit codes to the harness.** It used to report success even when the hook failed. (#2393)

### Subagent-Driven Development

- **`sdd-workspace` leaves a repo's own `.superpowers/sdd/.gitignore` alone.** It used to overwrite the file with `*` on every run, reverting any version a repo committed (for example, to track `progress.md` ledgers). It now writes the default only when no file exists. Thanks @aruizcu1989 for the fix. (#2161, #2399)
- **Plan markers stay repo-relative on Windows.** On Git Bash, `sdd-workspace` compared `git rev-parse`'s `C:/…` root with the plan's `/c/…` path, so every workspace marker recorded an absolute, machine-specific path. It now resolves the root the same way as the plan path. We found this while landing @t0domanh's Windows test fixes (#2149).

### Executing Plans

- **`task-done` now records tasks whose test command passes silently.** When a passing command printed nothing, `task-done` exited 1 without writing the ledger line, so a finished task looked unfinished. It now records `→ (no output)`. Thanks @KenM-BT for the report and Ada Sen for the fix. (#2385, #2388)

### Requesting Code Review

- **The example's base-SHA command survives skill arguments.** Claude Code replaces `$1` in a skill body with the second argument word, so invoking the skill with arguments turned `awk '{print $1}'` into `awk '{print <word>}'`. The example now uses `cut -d' ' -f1`, which contains no `$`. Thanks @errmakov for the report and @klemens-floege for the fix. (#2311, #2361)

### Systematic Debugging

- **The multi-layer diagnostic example no longer prints the secret it checks for.** `${IDENTITY:+SET}${IDENTITY:-UNSET}` and `env | grep IDENTITY` both echoed the signing identity's value into logs. The example now reports only whether the variable is set. Thanks @kennyg-g for the report and @m2dumpling for the fix. (#2375, #2380)

### Hermes Agent

- **Hermes' skill list now shows Superpowers skill descriptions.** Hermes lists each plugin skill with the description passed to `register_skill`, which defaults to empty. The plugin passed only a name and path, so every skill appeared blank and the model had nothing to choose from. The plugin now passes each skill's frontmatter description. Thanks @pepijn-blom for the fix. (#2284)

## v6.4.2 (2026-09-25)

`writing-plans` produces leaner plans, faster. Plans now record the decisions an implementer needs (signatures, test assertions, the spec's values) instead of writing out the code. Some frontier models, including Opus 5.5, could get overzealous during plan writing and, with certain prompting, would sometimes try to implement the entire project while designing the plan. The new skill keeps planning focused on the plan. When we reproduced the original report, the scratch builds went away, and plans took a quarter of the time and about a third of the tokens. Thanks to Harper Reed for the report and session bundle. (#2333)

### Writing Plans

- **A plan records decisions. It's not a transcript of the code.** "What a Step Contains" replaces the "No Placeholders" section. A test step names the test and its assertions. A code step gives the exact signature, the file, and the spec's values, and includes a body only for an algorithm those don't determine. A verification step gives the command and its passing output. A reference to another task goes through that task's Interfaces block. Placeholders are still called out as the opposite failure. (#2333)
- **Self-review checks proportion.** The plan compares its own length to the spec's. A plan several times longer than the spec is a transcript, and when code blocks dominate, bodies get replaced with signatures and test assertions. (#2333)
- **The plan's reader is described as capable:** an engineer who writes idiomatic code once they know the exact interface and test. This replaces "zero context, questionable taste." Steps are now sized as "one action with a checkable result" instead of "2-5 minutes." (#2333)
- Every plan written by the new skill executed 9/9 against planted-defect probes on Sonnet 5, the same result as full-code plans. (#2333)
- Removed `plan-document-reviewer-prompt.md`. Nothing referenced it. (#2333)

### Documentation

- Removed `CLAUDE.md`. Claude Code now reads `AGENTS.md` directly, but only when no `CLAUDE.md` exists, so keeping the one-line pointer would have hidden the real guidelines.

## v6.4.1 (2026-09-18)

v6.4.0 was never shipped. v6.4.1 is the first release with these changes. It holds back the new `proving-it-works-with-a-movie` skill, which is getting cleanup and robustness work and will return in a later release.

The new `diagnosing-superpowers` skill figures out what went wrong in a session. `executing-plans` is rebuilt as Native execution, a cheaper alternative to subagent-driven development. This release also adds support for three new harnesses: OpenCode 2.0, Muse, and Qwen Code.

### New Skills

- **`diagnosing-superpowers`**: when a session goes wrong (repeated work, an ignored plan, a skill that didn't fire, a surprising bill), ask your agent to "figure out what went wrong with superpowers in this session." It pins down the problem with you, reads the transcripts on disk, and reports what happened with `path:line` evidence for every finding. On request it builds a scrubbed bundle or drafts a GitHub issue for your approval, with the cited evidence left intact. Works on the current session or a past one. (#2236, #2287)

### Executing Plans

**Heads up:** `executing-plans` no longer stops every few tasks to check in with you. It runs the whole plan, then gets one review at the end.

- **Native (inline) execution is now a real mode.** `executing-plans` was a 64-line stub that measured the same as running with no plugin at all. It is rebuilt: the session implements every task itself under the same workspace, ledger, and stopping rules as subagent-driven development, then dispatches one fresh whole-branch review on the most capable model. `task-start` and `task-done` helpers keep the ledger and test log honest. It is the cheapest way to run a plan and runs well on a mid-tier session model. (#2318)
- **The plan handoff offers two approaches, Subagent-driven and Native,** says what each costs, and recommends one for this plan with a reason drawn from the plan. If you already chose one, it keeps your choice. (#2258, #2318)

### Writing Plans

- **You review the saved plan before anything runs.** Approving an idea or a scope no longer counts as approving a plan you haven't seen. (#2258)
- **Plans carry a Review Focus section**: up to five inputs or failure modes the spec implies but no task's tests exercise, each pinned by a test in the task that owns the code. In evals, every implementer shipped the same crash on an input the spec implied but never named; this section exists to catch that. (#2319)

### Brainstorming

- **Brainstorming finds out why you want the thing before proposing features,** reflects your intent back for correction, and ties your approval to the actual design and planning stages. The motivating session took "that scope is ok" as permission to scaffold. (#2258)

### Code Review

- **Reviewers judge behavior the spec doesn't mention by what a reasonable user would expect,** so a crash on an unnamed input no longer slides through as Minor. A "Declined to judge" list shows what the reviewer skipped, and the session running the plan decides each one. (#2319)
- The multi-commit `BASE_SHA` alternative is now `git merge-base origin/main HEAD`. A bare `origin/main` showed main's newer files as phantom deletions once main moved past the branch point. (#2133, #2118)

### Test-Driven Development

- **The project's suite defines green, not just your test file.** When a task named one test file, sessions ran only that file in 11 of 12 probe runs, so a broken test next door went unseen. The skill now says to run the project's test command and report every failure by name, including ones you didn't cause. (#2110)

### Subagent-Driven Development

- **Plans with the same basename no longer share a workspace.** `docs/alpha/plan.md` and `docs/beta/plan.md` resolved to one directory and `task-brief` silently overwrote the other plan's brief. Each workspace now records its owning plan; a collision gets its own directory. Existing workspaces are adopted in place. (#2138, #2045)
- **`review-package` rejects empty or non-descendant `BASE..HEAD` ranges** (exit 3), so an implementer that committed to the wrong branch can't produce a "clean" review of nothing. (#2136, #2050)
- **On Claude Code, the controller can run one layer down,** as a nested subagent on a mid-tier model. It measured about half the cost and wall clock. It's opt-in: ask for it, or tell your agent your session model is too expensive to spend on coordination. (#2320)

### New Harness Support

- **OpenCode 2.0.4+** is supported alongside V1. Skills register through V2's native API, and the bootstrap survives continuation, restart, forks, and compaction. Delegated child sessions no longer receive the controller's bootstrap. (#2106, #2306)
- **Muse**: native plugin manifest and SessionStart hook. `muse plugins install ./` then `muse plugins approve superpowers`. (#2317)
- **Qwen Code** added to the install docs: `qwen extensions install obra/superpowers`. (#2132)

### Fixes

- **Skills work when a packager strips executable bits.** The Codex marketplace and MiniMax Code's repackage both shipped our scripts non-executable, so every documented command failed with `Permission denied`. Skill prose now invokes bundled scripts through their interpreter (`bash scripts/foo.sh`, `node render-graphs.js`), and the SDD helpers call each other the same way. (#2301, #2134, #2040)
- The platform-support issue template applies a label that exists (`new-harness`). (#2250)

### Documentation

- `docs/testing.md` describes the Quorum eval lab, replacing stale Drill references and commands. (#2135)
- README: a "When Something Goes Wrong" section pointing at `diagnosing-superpowers`.
- **`AGENTS.md` is now the canonical contributor guidelines.** `CLAUDE.md` is a one-line reference to it. `AGENTS.md` used to be a symlink to `CLAUDE.md`, which Muse's installer rejects. (#2317)
- Adopted the Prime Radiant Community Code of Conduct. (#2122)

## v6.3.0 (2026-08-12)

### Harness Support

- **Devin CLI**: `devin plugins install obra/superpowers` now works, and skills auto-trigger at session start. (#1995)
- **Hermes Agent**: install from a git clone; skills register with Hermes' native loader and the bootstrap loads on the first turn. (#1922, #2025)
- **Grok Build CLI** added to the install docs. (#1919)

### Brainstorming

- **Ceremony now scales to the task.** Requests are classified as spike, bounded, or architectural; small tasks skip the two-document ritual. Every path still stops for your approval before implementation. (#2063)

### Subagent-Driven Development

- **Controllers no longer stall on plan conflicts.** Non-catastrophic conflicts and ambiguities get a recorded ruling and work continues; only destructive or irreversible actions still stop for a human. One donated session had sat blocked for almost nine hours on a question the controller could have decided. (#2077)
- **The pre-dispatch conflict scan records its checks in the ledger** instead of just asserting the plan is clean. (#2080)
- **Small same-shape tasks batch into one dispatch**, cutting subagent cost sharply on micro-task plans; batch reviews verify every file in the brief made it into the diff. (#2078)
- **Implementers and reviewers may not spawn their own subagents**, which was producing duplicate reviews. (#2059)
- **Plans carry a `Spec:` pointer** and SDD reads the spec at setup, so plan conflicts get resolved against the design instead of guessed at. (#2086)
- Reviewers re-read evidence they find illegible instead of re-running the test suite (#2089), and circuit-breaker rulings now show up in the Finish report.

### Codex

- Subagent waits are event-driven instead of poll-heavy, spawns pin model and reasoning effort explicitly, and the multi-agent reference is corrected against Codex source. (#2060, #2061, #2062)

### Finishing a Development Branch

- **Worktree removal no longer destroys untracked files.** When `git worktree remove` refuses because the tree holds uncommitted work, the skill stops, names the files, and asks — instead of reaching for `--force`. (#2016, #1223, #2024)

### Fixes

- `render-graphs.js` in writing-skills works on Windows.
- Corrected Copilot CLI backgrounding guidance for Windows. (#1929, #2006)
- `bump-version.sh` covers the Hermes manifest.

### Documentation

- README: added a table of contents and reorganized Getting Started.

## v6.2.0 (2026-07-23)

### Subagent-Driven Development

Two structural changes to how SDD tracks progress and closes out review findings, both developed against live eval campaigns.

- **The workspace is now plan-scoped.** `.superpowers/sdd/` had no plan identity and no end-of-life: a follow-up plan in the same working tree could read the previous plan's ledger as its own progress (observed in the wild, with multiple contamination rounds and ad-hoc workarounds). `sdd-workspace` now requires the plan file and resolves a per-plan directory, `.superpowers/sdd/<plan-basename>/`; `task-brief` and `review-package` write into their plan's directory (`review-package` gains the plan file as its first argument); the ledger names its plan on its first line; and the workspace is deleted once the final review is clean — git history is the durable record. Baseline evals showed controllers already refused foreign ledgers, but at a cost of 6–13 tool calls of cross-plan git forensics per resume; plan-scoping makes the answer structural instead. (25/25 baseline and GREEN eval runs documented in `docs/specs/` and `docs/plans/`.)
- **The review-fix loop resumes the implementer.** The lifecycle restructure gives fix rounds resume-the-implementer semantics instead of fresh dispatches, adds a scoped re-review prompt (`re-review-prompt.md`) so the re-reviewer checks the fixes rather than re-reading the whole task, and installs a five-round circuit breaker with controller adjudication when it trips. SKILL.md reorganizes by lifecycle, and its Red Flags convert to the house rationalization-table form.

### Skills

A branch-wide compression campaign: recap sections, social proof, and benefits-selling prose aimed at a reader who has already invoked the skill are gone, with every load-bearing argument folded into a rationalization-table row or moved to its point of use. Each cut was micro-tested with subagent probes, and the one cut that measurably degraded behavior was reworked rather than shipped.

- **`testing-anti-patterns.md` is now `writing-good-tests.md`.** The TDD reference doc is rebuilt as a positive catalog — six rules that lead with the GOOD example — and absorbs a falsifiability discipline: name the production change that would fail the test, derive expectations independently of the code under test, and a closing mutation check. It closes two holes by name: the string-presence trap (grep-style tests on scripts, skills, and prompts counterfeit falsifiability — the observable is behavior, never text) and the change-detector trap (a constant assertion can fail and still protect nothing), each with a hard stop in the gate function. Trivial code and human prose earn no test; the trigger broadens from "adding mocks" to any test writing.
- **TDD's "Why Order Matters" rebuttals survive as rationalization rows.** Deleting the section outright measurably degraded test-first behavior under "just write it, tests after" pressure (control 8/10 → treatment 5/10, corroborated on Claude and Codex), so each prose rebuttal now lives in its Common Rationalizations row — the section is gone but the arguments fire where an agent hits them mid-rationalization.
- **`finishing-a-development-branch` no longer offers to discard your work.** The completion menu dates from when throwing away branches was routine; "Discard this work" next to "Merge" advertised destroying finished, passing work. Discard survives as an explicit-request-only path with the same typed-confirmation ritual. The same pass made PR creation forge-agnostic (your forge's CLI or the URL printed on push, not a blessed list of tools) and fixed a real bug: the worktree path was recomputed after cleanup had already changed directory, so provenance checks never matched and cleanup silently no-oped.
- **Recap and persuasion prose removed across the library.** `brainstorming`, `systematic-debugging`, `dispatching-parallel-agents`, `verification-before-completion`, `executing-plans`, `subagent-driven-development`, `requesting-code-review`, `receiving-code-review`, `using-git-worktrees`, `writing-plans`, and `writing-skills` all drop their Bottom Line / Key Principles / Real-World Impact / Advantages sections; `using-git-worktrees` and `finishing-a-development-branch` convert their guard sections to the house Excuse/Reality rationalization table.

### Windows

- **The SessionStart hook now dispatches via Git Bash.** The hook's command string starts with a quoted path, which broke both shells Claude Code might hand it to: PowerShell parsed the quoted string as an expression and died with a parser error (#1751), and cmd.exe's quote-stripping rule truncated the command when the profile path contained a metacharacter like `(` (#1918) — either way the bootstrap silently never loaded. The hook now declares `shell: "bash"`, which Claude Code ≥ 2.1.81 resolves to Git for Windows directly, and which surfaces an actionable install prompt when Git Bash is missing. Older Claude Code versions ignore the unknown key and behave as before. Verified end-to-end on Linux, Windows 11 with Git Bash under a hostile path, and Windows 11 without Git Bash.

### Harness Support

- **Gemini CLI support is restored.** The v6.1.0 removal (on the news that Google had EOLed the Gemini CLI) was premature; the install docs and the `gemini-tools.md` tool-mapping reference are back while permanent removal gets a proper evaluation. (#1959)

### Fixes

- **`find-polluter.sh` actually finds test files now.** `find .` emits `./`-prefixed paths, so the documented `-path "src/**/*.test.ts"` pattern matched nothing — and `wc -l` on empty input then reported "Found 1". Fixed the prefix mismatch (#2008, #2011), plus two follow-ups: a caller-supplied `./`-prefixed pattern no longer double-prefixes into a never-matching form, and `**/` is also matched collapsed so tests directly under the base directory (`src/top.test.ts` vs `src/**/*.test.ts`) aren't silently skipped. The script gains a deterministic test suite.
- **The Codex package script works beyond macOS.** Deterministic-metadata tar flags were bsdtar-only spellings, staged file modes depended on two umasks canceling out, and the test's timestamp assertion parsed bsdtar's column layout in a US timezone. GNU tar now gets equivalent flags producing byte-identical headers, modes are pinned canonical, and the test asserts mtime via `tarfile`.
- **SDD's skill test no longer flakes.** The file's worst case exceeded the runner's per-file ceiling (raised to 900s), and the assert helpers matched free-form model prose case-sensitively; matching is now case-insensitive and `assert_order` dumps output on failure so the next flake is diagnosable.
- **Docs and test cleanup after the v6.1.0 reference pruning.** Dead links to the deleted `claude-code-tools.md`/`copilot-tools.md` are replaced with the current architecture (#1969), a dangling `#subagent-support` anchor in the Antigravity reference is dropped (#2010), and the Antigravity/Pi mapping tests assert only the surviving harness-specific mappings — scoped to the table so they fail again if it's deleted.

## v6.1.1 (2026-07-02)

### Codex

- **Codex no longer re-registers the Claude SessionStart hook.** v6.1.0 removed the Codex hook config and its manifest `hooks` pointer, meaning to stop Codex from installing a SessionStart hook — but with no `hooks` field, Codex fell back to auto-discovering `hooks/hooks.json`, the Claude Code SessionStart hook that the marketplace ships from the repo root, and re-registered it along with its install-time trust prompt. The Codex manifest now declares an explicit empty hooks object (`hooks: {}`), which Codex reads as "no hooks" instead of reaching the auto-discovery fallback. An absent field, `[]`, and an empty inline list all collapse back to the fallback, so the value has to be exactly `{}`.
- **Removed orphaned Codex session-start dead code.** `hooks/session-start-codex` had no caller once the Codex hook config was deleted, so it and its redundant test cases are gone. The worked shell-hook example in `docs/porting-to-a-new-harness.md` moves from Codex — now native skill discovery with no session-start hook — to Cursor, a live shell-hook harness, and the stale `hooks-codex.json` pointer in `docs/windows/polyglot-hooks.md` is corrected. The Codex plugin category is also fixed to "Developer Tools".

### Packaging

- **New `package-codex-plugin.sh` for building the Codex portal package.** A maintainer script produces a deterministic Codex "portal" archive — `.zip` by default, `tar.gz` on request — that normalizes entry timestamps, preserves executable modes, verifies every packaged skill ships its OpenAI metadata, includes the app and composer icons, and refuses to run against a dirty worktree. The packaged manifest keeps the source `hooks: {}` object so a portal-installed plugin avoids the same SessionStart auto-discovery, and the script can rebuild a byte-identical archive from a saved metadata source. Covered by a new test suite.

## v6.1.0 (2026-06-30)

### Lower Per-Session Token Cost

The `using-superpowers` bootstrap is injected into every session, so its size is paid for constantly. This release trims it and the per-harness references it points to, without dropping behavior-shaping content.

- **Compressed the `using-superpowers` bootstrap.** Replaced the graphviz skill-flow diagram with the prose it encoded, folded the standalone Instruction-Priority section into User Instructions, dropped the per-platform "How to Access Skills" walkthrough, and trimmed the Platform Adaptation pointer to the harnesses that still ship a reference file. The full Red Flags rationalization table and the user-instruction precedence rules are unchanged.
- **Pruned the per-harness tool-mapping references.** The verbose action-to-tool tables restated guidance modern agents already follow. Each reference file is trimmed to the harness-specific notes that still carry weight — subagent dispatch, task tracking, instructions-file paths — and `claude-code-tools.md` and `copilot-tools.md`, which had nothing harness-specific left, are deleted.

### Codex

- **Codex can install from the marketplace.** Codex marketplace sources expect a `.agents/plugins/marketplace.json` at the marketplace root; the repo only shipped the Claude marketplace file, so Codex could name the marketplace but found no installable plugin entries. A repo-local Codex marketplace manifest now points at the same repository root, so the plugin is installable from Codex.
- **Codex no longer ships a SessionStart hook.** Codex reliably triggers skills on its own, and the bootstrap hook made the UX worse rather than better. The Codex hook config (`hooks-codex.json`) and its manifest registration are removed.

### Harness Support

- **Gemini CLI support removed.** Google EOLed the Gemini CLI on 2026-06-18; the extension can no longer be installed or updated. Gemini is gone from the install docs, the subagent-capable platform lists, and the eval-harness description, and its tool-mapping reference is deleted.

## v6.0.3 (2026-06-18)

### Subagent-Driven Development

- **SDD scratch files moved out of `.git/`.** Claude Code treats `.git/` as a protected path and denies agent writes there, so an implementer subagent writing its report into `.git/sdd/` got blocked mid-run. Task briefs, implementer reports, review diffs, and the progress ledger now live in a self-ignoring `.superpowers/sdd/` directory in the working tree — kept out of `git status` and out of commits, and resolved per worktree by a shared `sdd-workspace` helper. One caveat: because the workspace is git-ignored working-tree scratch, `git clean -fdx` will delete the progress ledger; recover from `git log` if that happens. (#1780)

## v6.0.2 (2026-06-16)

### Install Fixes

- **We no longer ship the `evals` submodule.** It broke plugin installs for some users, so the eval harness now lives in its own repo, separate from the published plugin. (#1778, #1774)

## v6.0.1 (2026-06-16)

### Codex Fixes

- **Version display in the brainstorm companion** — packaged Codex plugins ship without a root `package.json`, so the visual companion reported its version as "unknown". `readSuperpowersVersion()` now falls back to `.codex-plugin/plugin.json` when `package.json` is absent.
- **Cleaner Codex plugin sync** — the sync-to-codex script now excludes `.gitmodules` and `.pre-commit-config.yaml`, keeping repo metadata out of the packaged Codex plugin.

## v6.0.0 (2026-06-16)

Superpowers 6.0 is a big release. The headline is a rewrite of how `subagent-driven-development` reviews each task — cheaper, stricter, and harder to game. 

While these numbers won't hold on every harness and for every workload, in our evals, Claude Code and Codex produce similar high-quality results roughly twice as fast and while spending almost 50% fewer tokens.

It also adds three new harnesses (Kimi Code, Pi, and Antigravity), gives the brainstorming visual companion a better security model, and rewrites a number of skills' tool calls to be significantly more vendor-neutral.

### Visible Changes

- **The two per-task reviewer prompts became one.** `spec-reviewer-prompt.md` and `code-quality-reviewer-prompt.md` are gone, replaced by a single `task-reviewer-prompt.md`. If you dispatch the old files directly, switch to the new one.
- **The legacy global worktree directory is gone.** `using-git-worktrees` and `finishing-a-development-branch` no longer use `~/.config/superpowers/worktrees/`. Worktrees now land in the project — an existing `.worktrees/` or `worktrees/` if you have one, otherwise a fresh `.worktrees/` — unless you say otherwise.

### New Harness Support

Superpowers now runs on three more harnesses. Each ships its own bootstrap, a tool-mapping reference, and tests, and each gets its own install section in the README.

- **Kimi Code** — a plugin manifest, install docs, and manifest tests; install from Kimi's marketplace or straight from the repo. (initial manifest by @qer)
- **Pi** — a session-start extension that registers the skills and injects the `using-superpowers` bootstrap. Pi has native skills, so it needs no compatibility shim.
- **Antigravity (`agy`)** — installs the plugin directly and bootstraps from the first message; verified end-to-end against the standard "make a react todo list" acceptance test.

### Subagent-Driven Development

A long run of cost-and-quality experiments on real projects reshaped how the controller reviews each task. The old flow ran two reviewers per task and leaned on the controller's judgment for model choice and severity, and both turned out to be expensive and easy to game. The new flow runs one reviewer per task, hands work off as files instead of pasted text, and takes several judgment calls away from the controller.

- **One reviewer per task, two verdicts.** A single `task-reviewer-prompt.md` reads the task's diff once and returns both a spec-compliance verdict and a quality verdict, so one fix pass clears both. A new "can't verify from the diff" verdict flags requirements that live in untouched code, for the controller to check itself. (#1538, #1543)
- **One broad review at the end.** The run finishes with a single whole-branch review on the most capable model, instead of re-reviewing everything task by task.
- **Plans get a pre-flight read.** Before the first task, the controller checks the plan for internal conflicts — and for anything the plan asks for that a reviewer would flag as a defect — and raises it all at once, rather than stumbling into it mid-run.
- **Diffs and task text move as files.** A pasted diff parks itself permanently in the most expensive context, and a reviewer without one rebuilds it by hand — the single biggest reviewer cost. Two new scripts, `task-brief` and `review-package`, write the task text and the review diff to files for the subagent to read.
- **Every dispatch states its model.** Left to choose, controllers stopped naming a model at all — and an unnamed model quietly inherits the session's most expensive one, so one run put all 26 of its reviewers on the top tier. The templates now require a model, with guidance that reaches for cheaper tiers when the work allows.
- **The controller can't tell a reviewer what to ignore.** Real runs caught controllers coaching reviewers to skip a finding or call it "Minor at most," and the flaw shipped. Suppressing findings and pre-rating severity are now banned outright, and a defect the plan itself mandates gets reported for you to decide on rather than waved through.
- **Reviewers are read-only and skeptical of rationales.** Review no longer touches the working tree or branch — a reviewer running `git checkout` had been orphaning later commits — and an implementer's "I left this unabstracted on purpose" no longer talks a reviewer out of a real finding.
- **Stronger evidence and reporting.** Reviewers back each answer with a file and line, the implementer's report moves to a file and carries red/green evidence when TDD applies, and a progress ledger lets a controller that loses its context resume instead of redoing finished work. (#994)

### Writing Plans

Plans now carry the structure the controller and reviewers used to re-derive on every dispatch.

- **A Global Constraints block** lists the rules that bind every task — version floors, dependency limits, naming and copy, exact values — copied in verbatim, so they actually reach the implementers and reviewers downstream.
- **A per-task Interfaces block** names exactly what each task consumes and produces, so an implementer who sees only its own task still knows its neighbors' contracts.
- **Right-sizing guidance** keeps a task at the size that earns its own test cycle and a reviewer's pass, folding setup, config, and docs into the task that needs them. In testing, a plan written this way needed one round of fixes where the control needed two to four — and the control shipped a real bug.

### Brainstorming Visual Companion

The visual companion is a small web server the agent opens alongside the conversation. It had no authentication at all, so on a shared or remote machine anyone who could reach the port could read your brainstorm — or inject events the agent treats as your input. This release gives it a real security model and makes it survive restarts and dropped connections.

- **A per-session key now guards everything.** The agent's URL carries a one-time key, the browser tucks it into a tab-scoped cookie, and every request and WebSocket connection has to present it. This closes the door to stray local tabs and routable remote hosts alike, including the DNS-rebinding case an origin allowlist can't catch. (Closes #1014)
- **The file server stays in its sandbox.** It refuses symlinks, dotfiles, and any path that climbs out of the content directory, ignores macOS resource-fork files, and sends the usual no-store and deny-framing headers. Files that hold the session key are written owner-only.
- **The companion is offered only when it helps.** The skill raises it the first time a question would read better shown than told, as its own message, and lets a decline stand. Accepting opens your browser to the first screen. (Closes #755)
- **It survives restarts and flaky connections.** Given a project directory, the server keeps the same port and key across restarts, so an open tab simply reconnects. The page reconnects on its own, shows a live status pill, and raises a "paused" overlay while the server is down.
- **Longer idle life, safer shutdown.** The idle timeout went from 30 minutes to 4 hours, and `stop-server.sh` now confirms it owns the right process before signaling, so it never kills an unrelated `node` after a reboot. (#1703)
- **Windows launch hardening** — consolidated shell detection, and Windows now relies on the idle timeout for shutdown, since Node can't track POSIX process ownership across MSYS2.


### Existing Harness Updates

- **Codex** now bootstraps through its own SessionStart hook rather than shared wiring, and the Codex App gained an install section and fuller tool docs (web search, `AGENTS.md`, personal skills). (#1540)
- **OpenCode** got an action-based tool mapping across its plugin, install doc, and README, plus a bootstrap-caching test.
- **Cursor**'s manifest dropped its `agents` and `commands` entries, since those directories no longer exist.

### One Set of Skills, Every Harness

The skills used to speak Claude Code's dialect — "use the Task tool," "put it in CLAUDE.md." This release rewrites that vocabulary in terms of what you're actually doing ("dispatch a subagent," "your instructions file") and adds a per-harness reference that maps each action to the right tool, checked against each runtime. Prose that named "Claude" now says "your agent."

- **A tool reference per harness** at `skills/using-superpowers/references/`, covering Claude Code, Codex, Copilot, Gemini, Pi, and Antigravity.
- **`finishing-a-development-branch` went forge-neutral** — it no longer hardcodes `gh pr create`, so agents push with whatever forge tooling they have. (#1609)
- **One rename:** "Claude Search Optimization" is now "Skill Discovery Optimization," since the technique isn't Claude-specific.

### Writing Skills

Two additions for skill authors.

- **Match the Form to the Failure** — a short table for picking the right kind of guidance. A flat "don't do X" works for discipline slips but backfires when the problem is the *shape* of an output, where a worked example does better. The table, and a tighter scope on the existing rationalization section, steer authors to the form that actually helps.
- **Micro-Test Wording** — a cheap way to check a phrasing before committing to it: sample it a handful of times against a no-guidance control and read every result by hand, treating run-to-run variance as a warning sign.

### Testing

Skill-behavior testing moved out of `tests/` into a new `evals/` submodule built on "drill," which runs real Claude Code, Codex, and Gemini sessions and judges them with an LLM. Several in-tree bash suites retired once a stricter drill scenario covered them; the few with no equivalent stayed. From here on, `tests/` holds plugin-code tests and `evals/` holds skill-behavior tests, and `docs/testing.md` explains the split. New backends reach Antigravity, Pi, and more models, and new shell-lint and pre-commit checks guard the harness. (#1541)

### Bug Fixes

- **systematic-debugging no longer forces every session into extended thinking.** One bullet held the exact keyword Claude Code scans for, quietly tripping the switch on every session that loaded the skill. A hyphen breaks the keyword; the text still reads. (#1283, by @Nick Galatis)
- **The Windows SessionStart hook stopped printing a write error every session** — each `printf` now routes through `cat` to absorb the broken pipe, and the output is otherwise unchanged. (#1612, reported by @silvertakana)
- **Windows foreground mode** tracks the right process and clears its owner PID on MSYS2. (by @nestorluiscamachopaz)
- **The `using-superpowers` bootstrap** no longer lists "debugging" as a skill that doesn't exist. (reported by @mhat)
- **The TDD skill** links the testing anti-patterns reference. (#1532, #1529; link fix #1474 by @Stable Genius)
- **`using-git-worktrees`** fixes its step numbering and drops stale Cursor references. (#1522, and by @fuleinist)
- **The Codex review skill** swaps a private in-joke for plain guidance. (#1531)

### Documentation & Contributor Guidelines

- **A guide to porting Superpowers to a new harness** (`docs/porting-to-a-new-harness.md`) lays out the three pieces every integration needs and the one rule that makes or breaks it: load the bootstrap at session start.
- **Every PR and issue now discloses how it was made** — model, harness, version, and installed plugins, or a note that it was written by hand. We weigh a contribution differently depending on what produced it. PRs also target `dev`, not `main`. The PR template, all three issue templates, and a new platform-support template carry this.

### Contributors

Thanks to @mattvanhorn, @nawfal, @Nick Galatis, @silvertakana, @nestorluiscamachopaz, @qer, @mhat, @Stable Genius, @fuleinist, @dev_Hakaze, @robotsnh, Rahul, and @arittr.

## v5.1.0 (2026-04-30)

### Removals

- **Legacy slash commands removed** — `/brainstorm`, `/execute-plan`, and `/write-plan` are gone. They were deprecated stubs that did nothing but tell the user to invoke the corresponding skill. Invoke `superpowers:brainstorming`, `superpowers:executing-plans`, and `superpowers:writing-plans` directly instead. (#1188)
- **`superpowers:code-reviewer` named agent removed** — the agent was the plugin's only named agent and was used by exactly two skills, while every other reviewer/implementer subagent in the repo dispatches `general-purpose` with a prompt template alongside its skill. The agent's persona and checklist have been merged into `skills/requesting-code-review/code-reviewer.md` as a self-contained Task-dispatch template. Anyone dispatching `Task (superpowers:code-reviewer)` should switch to `Task (general-purpose)` with the prompt template instead. (PR #1299)
- **Integration sections removed from skills** — these were a legacy of the time before agents had native skills systems and didn't help with steering.

### Worktree Skills Rewrite

`using-git-worktrees` and `finishing-a-development-branch` now detect when the agent is already running inside an isolated worktree and prefer the harness's native worktree controls before falling back to `git worktree`. Behavior was TDD-validated and cross-platform-checked across five harnesses. (PRI-974, PR #1121)

- **Environment detection** — both skills check `GIT_DIR != GIT_COMMON` before doing anything; if already in a linked worktree, creation is skipped entirely. A submodule guard prevents false detection.
- **Consent before creating worktrees** — `using-git-worktrees` no longer creates worktrees implicitly; the skill asks the user first. Fixes #991 (subagent-driven-development was auto-creating worktrees without consent).
- **Native tool preference (Step 1a)** — when the harness exposes its own worktree tool (e.g. Codex), the skill defers to it. The user's stated preference is respected when expressed.
- **Provenance-based cleanup** — `finishing-a-development-branch` only cleans up worktrees inside `.worktrees/` (created by superpowers); anything outside is left alone. Fixes #940 (Option 2 was incorrectly cleaning up worktrees), #999 (merge-then-remove ordering), and #238 (`cd` to repo root before `git worktree remove`).
- **Detached HEAD handling** — the finishing menu collapses to two options when there is no branch to merge from.
- **Hardcoded `/Users/jesse` paths** in skill examples replaced with generic placeholders. (#858, PR #1122)

### Contributor Guidelines for AI Agents

Two new sections at the top of `CLAUDE.md` (symlinked to `AGENTS.md`) speak directly to AI agents. An audit of the last 100 closed PRs against this repo showed a 94% rejection rate driven by AI-generated slop: agents that didn't read the PR template, opened duplicates, fabricated problem descriptions, or pushed fork- or domain-specific changes upstream.

- **Pre-submission checklist** — read the PR template, search for existing PRs, verify a real problem exists, confirm the change belongs in core, and show the human partner the complete diff before submitting.
- **What we will not accept** — third-party dependencies, "compliance" rewrites of skill content, project-specific configuration, bulk PRs, speculative fixes, domain-specific skills, fork-specific changes, fabricated content, and bundled unrelated changes.
- **New harness PRs require a session transcript** — most past new-harness integrations copied skill files or wrapped with `npx skills` instead of loading the `using-superpowers` bootstrap at session start. The acceptance test ("Let's make a react todo list" must auto-trigger `brainstorming` in a clean session) and a complete transcript are now required.

### Codex Plugin Mirror Tooling

New `sync-to-codex-plugin` script mirrors superpowers into the OpenAI Codex plugin marketplace as `prime-radiant-inc/openai-codex-plugins`. Path/user-agnostic so any team member can run it. (PR #1165)

- Clones the fork fresh into a temp directory per run, regenerates overlays inline, and opens a PR; auto-detects upstream from the script's own location and preflights `rsync`/`git`/`gh auth`/`python3`.
- `--bootstrap` flag for first-time setup; `EXCLUDES` patterns anchored to source root; `assets/` excluded.
- Mirrors `CODE_OF_CONDUCT.md`; drops the `agents/openai.yaml` overlay.
- Seeds `interface.defaultPrompt` in the mirrored `plugin.json`. (PR #1180 by @arittr)
- Codex plugin files are committed to the source repo so the sync script uses canonical versions; Codex marketplace metadata is preserved.

### OpenCode

- **Bootstrap content cached at module level** — `getBootstrapContent()` was calling `fs.existsSync` + `fs.readFileSync` + frontmatter regex on every agent step (the `experimental.chat.messages.transform` hook fires on every step in OpenCode's agent loop). Now read once, cached for the session lifetime, with a null sentinel for the missing-file case. 15 regression tests cover cache behavior, fs call counts, the injection guard, the missing-file sentinel, and cache reset. (Fixes #1202)
- **Integration tests modernized**.
- **Install caveats clarified** in the README.

### Code Review Consolidation

`requesting-code-review` is now self-contained: the persona, checklist, and dispatch template live in `skills/requesting-code-review/code-reviewer.md` and the skill dispatches `Task (general-purpose)` directly. (PR #1299)

- **Single source of truth** — the persona/checklist that previously lived in both `agents/code-reviewer.md` and the skill's placeholder template (and drifted independently) is now one file.
- **`subagent-driven-development` follows suit** — its `code-quality-reviewer-prompt.md` now dispatches `Task (general-purpose)` instead of the named agent.
- **Behavioral test added** — `tests/claude-code/test-requesting-code-review.sh` plants real bugs (SQL injection, plaintext password handling, credential logging) into a tiny project and asserts the dispatched reviewer flags every planted issue at Critical/Important severity and refuses to approve the diff.

> Note: `tests/claude-code/test-requesting-code-review.sh` and `tests/claude-code/test-document-review-system.sh` (mentioned later in this document) were lifted into drill scenarios on 2026-05-06 and removed from `tests/`. See `evals/scenarios/code-review-catches-planted-bugs.yaml` and `evals/scenarios/spec-reviewer-catches-planted-flaws.yaml`. The references above and below are preserved as dated artifacts of the work this section describes.
- **Codex and Copilot workaround docs trimmed** — the "Named agent dispatch" sections in `references/codex-tools.md` and `references/copilot-tools.md` documented how to flatten a named agent into a generic dispatch. With no named agents shipping, the workaround is unnecessary; both sections were dropped.

### Subagent-Driven Development

- **No more pause every 3 tasks** — the "review after each batch (3 tasks)" cadence in `requesting-code-review` (originally for `executing-plans`) was leaking into `subagent-driven-development`. Replaced with "each task or at natural checkpoints" plus an explicit continuous-execution directive.
- **SDD integration test now runs its assertions** — three independent bugs caused the test to silently bail before printing any verification results: an unresolved `..` segment in the working-dir path, a `set -euo pipefail` interaction with `find | sort | head -1` (SIGPIPE on the producer killed the script), and a missing `--plugin-dir` on the `claude -p` invocation that caused the test to load the installed plugin instead of the working tree. All three fixed; six verification tests now actually run against a real end-to-end SDD run.

### Cursor

- **Windows SessionStart hook** routed through `run-hook.cmd` instead of invoking the extensionless `session-start` script directly. Fixes Windows opening the file in an editor instead of running it. Also removed an accidental UTF-8 BOM from `hooks-cursor.json`.

### Gemini CLI

- **Subagent dispatch mapping** — Gemini's `Task` dispatch now maps to `@agent-name` / `@generalist`, with parallel subagent dispatch documented for independent tasks.

### Skills

- **Terminology cleanups** across skill content.

### Documentation & Install

- **Factory Droid installation instructions** added to README.
- **Quickstart install links** in README. (PR #1293 by @arittr)
- **Codex plugin install guidance** updated. (PR #1288 by @arittr)
- **Codex `wait` mapping corrected** to `wait_agent` in the tools reference.
- **Install order reorganized**; Codex install instructions cleaned up.
- **Removed vestigial `CHANGELOG.md`** in favor of `RELEASE-NOTES.md` as the single source. (PR #1163 by @shaanmajid)
- **Discord invite link** fixed; release announcements link and a detailed Discord description added to the Community section.

### Community

- @shaanmajid — vestigial `CHANGELOG.md` removal (PR #1163)
- @arittr — README quickstart install links (#1293), Codex plugin install guidance (#1288), `sync-to-codex-plugin` `interface.defaultPrompt` seed (#1180)

## v5.0.7 (2026-03-31)

### GitHub Copilot CLI Support

- **SessionStart context injection** — Copilot CLI v1.0.11 added support for `additionalContext` in sessionStart hook output. The session-start hook now detects the `COPILOT_CLI` environment variable and emits the SDK-standard `{ "additionalContext": "..." }` format, giving Copilot CLI users the full superpowers bootstrap at session start. (Original fix by @culinablaz in PR #910)
- **Tool mapping** — added `references/copilot-tools.md` with the full Claude Code to Copilot CLI tool equivalence table
- **Skill and README updates** — added Copilot CLI to the `using-superpowers` skill's platform instructions and README installation section

### OpenCode Fixes

- **Skills path consistency** — the bootstrap text no longer advertises a misleading `configDir/skills/superpowers/` path that didn't match the runtime path. The agent should use the native `skill` tool, not navigate to files by path. Tests now use consistent paths derived from a single source of truth. (#847, #916)
- **Bootstrap as user message** — moved bootstrap injection from `experimental.chat.system.transform` to `experimental.chat.messages.transform`, prepending to the first user message instead of adding a system message. Avoids token bloat from system messages repeated every turn (#750) and fixes compatibility with Qwen and other models that break on multiple system messages (#894).

## v5.0.6 (2026-03-24)

### Inline Self-Review Replaces Subagent Review Loops

The subagent review loop (dispatching a fresh agent to review plans/specs) doubled execution time (~25 min overhead) without measurably improving plan quality. Regression testing across 5 versions with 5 trials each showed identical quality scores regardless of whether the review loop ran.

- **brainstorming** — replaced Spec Review Loop (subagent dispatch + 3-iteration cap) with inline Spec Self-Review checklist: placeholder scan, internal consistency, scope check, ambiguity check
- **writing-plans** — replaced Plan Review Loop (subagent dispatch + 3-iteration cap) with inline Self-Review checklist: spec coverage, placeholder scan, type consistency
- **writing-plans** — added explicit "No Placeholders" section defining plan failures (TBD, vague descriptions, undefined references, "similar to Task N")
- Self-review catches 3-5 real bugs per run in ~30s instead of ~25 min, with comparable defect rates to the subagent approach

### Brainstorm Server

- **Session directory restructured** — the brainstorm server session directory now contains two peer subdirectories: `content/` (HTML files served to the browser) and `state/` (events, server-info, pid, log). Previously, server state and user interaction data were stored alongside served content, making them accessible over HTTP. The `screen_dir` and `state_dir` paths are both included in the server-started JSON. (Reported by 吉田仁)

### Bug Fixes

- **Owner-PID lifecycle fixes** — the brainstorm server's owner-PID monitoring had two bugs causing false shutdowns within 60 seconds: (1) EPERM from cross-user PIDs (Tailscale SSH, etc.) was treated as "process dead", and (2) on WSL the grandparent PID resolves to a short-lived subprocess that exits before the first lifecycle check. Fixed by treating EPERM as "alive" and validating the owner PID at startup — if it's already dead, monitoring is disabled and the server relies on the 30-minute idle timeout. This also removes the Windows/MSYS2-specific carve-out from `start-server.sh` since the server now handles it generically. (#879)
- **writing-skills** — corrected false claim that SKILL.md frontmatter supports "only two fields"; now says "two required fields" and links to the agentskills.io specification for all supported fields (PR #882 by @arittr)

### Codex App Compatibility

- **codex-tools** — added named agent dispatch mapping documenting how to translate Claude Code's named agent types to Codex's `spawn_agent` with worker roles (PR #647 by @arittr)
- **codex-tools** — added environment detection and Codex App finishing sections for worktree-aware skills (by @arittr)
- **Design spec** — added Codex App compatibility design spec (PRI-823) covering read-only environment detection, worktree-safe skill behavior, and sandbox fallback patterns (by @arittr)

## v5.0.5 (2026-03-17)

### Bug Fixes

- **Brainstorm server ESM fix** — renamed `server.js` → `server.cjs` so the brainstorming server starts correctly on Node.js 22+ where the root `package.json` `"type": "module"` caused `require()` to fail. (PR #784 by @sarbojitrana, fixes #774, #780, #783)
- **Brainstorm owner-PID on Windows** — skip PID lifecycle monitoring on Windows/MSYS2 where the PID namespace is invisible to Node.js, preventing the server from self-terminating after 60 seconds. (#770, docs from PR #768 by @lucasyhzlu-debug)
- **stop-server.sh reliability** — verify the server process actually died before reporting success. SIGTERM + 2s wait + SIGKILL fallback. (#723)

### Changed

- **Execution handoff** — restore user choice between subagent-driven and inline execution after plan writing. Subagent-driven is recommended but no longer mandatory.

## v5.0.4 (2026-03-16)

### Review Loop Refinements

Dramatically reduces token usage and speeds up spec and plan reviews by eliminating unnecessary review passes and tightening reviewer focus.

- **Single whole-plan review** — plan reviewer now reviews the complete plan in one pass instead of chunk-by-chunk. Removed all chunk-related concepts (`## Chunk N:` headings, 1000-line chunk limits, per-chunk dispatch).
- **Raised the bar for blocking issues** — both spec and plan reviewer prompts now include a "Calibration" section: only flag issues that would cause real problems during implementation. Minor wording, stylistic preferences, and formatting quibbles should not block approval.
- **Reduced max review iterations** — from 5 to 3 for both spec and plan review loops. If the reviewer is calibrated correctly, 3 rounds is plenty.
- **Streamlined reviewer checklists** — spec reviewer trimmed from 7 categories to 5; plan reviewer from 7 to 4. Removed formatting-focused checks (task syntax, chunk size) in favor of substance (buildability, spec alignment).

### OpenCode

- **One-line plugin install** — OpenCode plugin now auto-registers the skills directory via a `config` hook. No symlinks or `skills.paths` config needed. Install is just adding one line to `opencode.json`. (PR #753)
- **Added `package.json`** so OpenCode can install superpowers as an npm package from git.

### Bug Fixes

- **Verify server actually stopped** — `stop-server.sh` now confirms the process is dead before reporting success. SIGTERM + 2s wait + SIGKILL fallback. Reports failure if the process survives. (PR #751)
- **Generic agent language** — brainstorm companion waiting page now says "the agent" instead of "Claude".

## v5.0.3 (2026-03-15)

### Cursor Support

- **Cursor hooks** — added `hooks/hooks-cursor.json` with Cursor's camelCase format (`sessionStart`, `version: 1`) and updated `.cursor-plugin/plugin.json` to reference it. Fixed platform detection in `session-start` to check `CURSOR_PLUGIN_ROOT` first (Cursor may also set `CLAUDE_PLUGIN_ROOT`). (Based on PR #709)

### Bug Fixes

- **Stop firing SessionStart hook on `--resume`** — the startup hook was re-injecting context on resumed sessions, which already have the context in their conversation history. The hook now fires only on `startup`, `clear`, and `compact`.
- **Bash 5.3+ hook hang** — replaced heredoc (`cat <<EOF`) with `printf` in `hooks/session-start`. Fixes indefinite hang on macOS with Homebrew bash 5.3+ caused by a bash regression with large variable expansion in heredocs. (#572, #571)
- **POSIX-safe hook script** — replaced `${BASH_SOURCE[0]:-$0}` with `$0` in `hooks/session-start`. Fixes "Bad substitution" error on Ubuntu/Debian where `/bin/sh` is dash. (#553)
- **Portable shebangs** — replaced `#!/bin/bash` with `#!/usr/bin/env bash` in all shell scripts. Fixes execution on NixOS, FreeBSD, and macOS with Homebrew bash where `/bin/bash` is outdated or missing. (#700)
- **Brainstorm server on Windows** — auto-detect Windows/Git Bash (`OSTYPE=msys*`, `MSYSTEM`) and switch to foreground mode, fixing silent server failure caused by `nohup`/`disown` process reaping. (#737)
- **Codex docs fix** — replaced deprecated `collab` flag with `multi_agent` in Codex documentation. (PR #749)

## v5.0.2 (2026-03-11)

### Zero-Dependency Brainstorm Server

**Removed all vendored node_modules — server.js is now fully self-contained**

- Replaced Express/Chokidar/WebSocket dependencies with zero-dependency Node.js server using built-in `http`, `fs`, and `crypto` modules
- Removed ~1,200 lines of vendored `node_modules/`, `package.json`, and `package-lock.json`
- Custom WebSocket protocol implementation (RFC 6455 framing, ping/pong, proper close handshake)
- Native `fs.watch()` file watching replaces Chokidar
- Full test suite: HTTP serving, WebSocket protocol, file watching, and integration tests

### Brainstorm Server Reliability

- **Auto-exit after 30 minutes idle** — server shuts down when no clients are connected, preventing orphaned processes
- **Owner process tracking** — server monitors the parent harness PID and exits when the owning session dies
- **Liveness check** — skill verifies server is responsive before reusing an existing instance
- **Encoding fix** — proper `<meta charset="utf-8">` on served HTML pages

### Subagent Context Isolation

- All delegation skills (brainstorming, dispatching-parallel-agents, requesting-code-review, subagent-driven-development, writing-plans) now include context isolation principle
- Subagents receive only the context they need, preventing context window pollution

## v5.0.1 (2026-03-10)

### Agentskills Compliance

**Brainstorm-server moved into skill directory**

- Moved `lib/brainstorm-server/` → `skills/brainstorming/scripts/` per the [agentskills.io](https://agentskills.io) specification
- All `${CLAUDE_PLUGIN_ROOT}/lib/brainstorm-server/` references replaced with relative `scripts/` paths
- Skills are now fully portable across platforms — no platform-specific env vars needed to locate scripts
- `lib/` directory removed (was the last remaining content)

### New Features

**Gemini CLI extension**

- Native Gemini CLI extension support via `gemini-extension.json` and `GEMINI.md` at repo root
- `GEMINI.md` @imports `using-superpowers` skill and tool mapping table at session start
- Gemini CLI tool mapping reference (`skills/using-superpowers/references/gemini-tools.md`) — translates Claude Code tool names (Read, Write, Edit, Bash, etc.) to Gemini CLI equivalents (read_file, write_file, replace, etc.)
- Documents Gemini CLI limitations: no subagent support, skills fall back to `executing-plans`
- Extension root at repo root for cross-platform compatibility (avoids Windows symlink issues)
- Install instructions added to README

### Improvements

**Multi-platform brainstorm server launch**

- Per-platform launch instructions in visual-companion.md: Claude Code (default mode), Codex (auto-foreground via `CODEX_CI`), Gemini CLI (`--foreground` with `is_background`), and fallback for other environments
- Server now writes startup JSON to `$SCREEN_DIR/.server-info` so agents can find the URL and port even when stdout is hidden by background execution

**Brainstorm server dependencies bundled**

- `node_modules` vendored into the repo so the brainstorm server works immediately on fresh plugin installs without requiring `npm` at runtime
- Removed `fsevents` from bundled deps (macOS-only native binary; chokidar falls back gracefully without it)
- Fallback auto-install via `npm install` if `node_modules` is missing

**OpenCode tool mapping fix**

- `TodoWrite` → `todowrite` (was incorrectly mapped to `update_plan`); verified against OpenCode source

### Bug Fixes

**Windows/Linux: single quotes break SessionStart hook** (#577, #529, #644, PR #585)

- Single quotes around `${CLAUDE_PLUGIN_ROOT}` in hooks.json fail on Windows (cmd.exe doesn't recognize single quotes as path delimiters) and on Linux (single quotes prevent variable expansion)
- Fix: replaced single quotes with escaped double quotes — works across macOS bash, Windows cmd.exe, Windows Git Bash, and Linux, with and without spaces in paths
- Verified on Windows 11 (NT 10.0.26200.0) with Claude Code 2.1.72 and Git for Windows

**Brainstorming spec review loop skipped** (#677)

- The spec review loop (dispatch spec-document-reviewer subagent, iterate until approved) existed in the prose "After the Design" section but was missing from the checklist and process flow diagram
- Since agents follow the diagram and checklist more reliably than prose, the spec review step was being skipped entirely
- Added step 7 (spec review loop) to the checklist and corresponding nodes to the dot graph
- Tested with `claude --plugin-dir` and `claude-session-driver`: worker now correctly dispatches the reviewer

**Cursor install command** (PR #676)

- Fixed Cursor install command in README: `/plugin-add` → `/add-plugin` (confirmed via Cursor 2.5 release announcement)

**User review gate in brainstorming** (#565)

- Added explicit user review step between spec completion and writing-plans handoff
- User must approve the spec before implementation planning begins
- Checklist, process flow, and prose updated with the new gate

**Session-start hook emits context only once per platform**

- Hook now detects whether it's running in Claude Code or another platform
- Emits `hookSpecificOutput` for Claude Code, `additional_context` for others — prevents double context injection

**Linting fix in token analysis script**

- `except:` → `except Exception:` in `tests/claude-code/analyze-token-usage.py`

### Maintenance

**Removed dead code**

- Deleted `lib/skills-core.js` and its test (`tests/opencode/test-skills-core.js`) — unused since February 2026
- Removed skills-core existence check from `tests/opencode/test-plugin-loading.sh`

### Community

- @karuturi — Claude Code official marketplace install instructions (PR #610)
- @mvanhorn — session-start hook dual-emit fix, OpenCode tool mapping fix
- @daniel-graham — linting fix for bare except
- PR #585 author — Windows/Linux hooks quoting fix

---

## v5.0.0 (2026-03-09)

### Breaking Changes

**Specs and plans directory restructured**

- Specs (brainstorming output) now save to `docs/superpowers/specs/YYYY-MM-DD-<topic>-design.md`
- Plans (writing-plans output) now save to `docs/superpowers/plans/YYYY-MM-DD-<feature-name>.md`
- User preferences for spec/plan locations override these defaults
- All internal skill references, test files, and example paths updated to match
- Migration: move existing files from `docs/superpowers-prepared/plans/` to new locations if desired

**Subagent-driven development mandatory on capable harnesses**

Writing-plans no longer offers a choice between subagent-driven and executing-plans. On harnesses with subagent support (Claude Code, Codex), subagent-driven-development is required. Executing-plans is reserved for harnesses without subagent capability, and now tells the user that Superpowers works better on a subagent-capable platform.

**Executing-plans no longer batches**

Removed the "execute 3 tasks then stop for review" pattern. Plans now execute continuously, stopping only for blockers.

**Slash commands deprecated**

`/brainstorm`, `/write-plan`, and `/execute-plan` now show deprecation notices pointing users to the corresponding skills. Commands will be removed in the next major release.

### New Features

**Visual brainstorming companion**

Optional browser-based companion for brainstorming sessions. When a topic would benefit from visuals, the brainstorming skill offers to show mockups, diagrams, comparisons, and other content in a browser window alongside terminal conversation.

- `lib/brainstorm-server/` — WebSocket server with browser helper library, session management scripts, and dark/light themed frame template ("Superpowers Brainstorming" with GitHub link)
- `skills/brainstorming/visual-companion.md` — Progressive disclosure guide for server workflow, screen authoring, and feedback collection
- Brainstorming skill adds a visual companion decision point to its process flow: after exploring project context, the skill evaluates whether upcoming questions involve visual content and offers the companion in its own message
- Per-question decision: even after accepting, each question is evaluated for whether browser or terminal is more appropriate
- Integration tests in `tests/brainstorm-server/`

**Document review system**

Automated review loops for spec and plan documents using subagent dispatch:

- `skills/brainstorming/spec-document-reviewer-prompt.md` — Reviewer checks completeness, consistency, architecture, and YAGNI
- `skills/writing-plans/plan-document-reviewer-prompt.md` — Reviewer checks spec alignment, task decomposition, file structure, and file size
- Brainstorming dispatches spec reviewer after writing the design doc
- Writing-plans includes chunk-based plan review loop after each section
- Review loops repeat until approved or escalate after 5 iterations
- End-to-end tests in `tests/claude-code/test-document-review-system.sh`
- Design spec and implementation plan in `docs/superpowers/`

**Architecture guidance across the skill pipeline**

Design-for-isolation and file-size-awareness guidance added to brainstorming, writing-plans, and subagent-driven-development:

- **Brainstorming** — New sections: "Design for isolation and clarity" (clear boundaries, well-defined interfaces, independently testable units) and "Working in existing codebases" (follow existing patterns, targeted improvements only)
- **Writing-plans** — New "File Structure" section: map out files and responsibilities before defining tasks. New "Scope Check" backstop: catch multi-subsystem specs that should have been decomposed during brainstorming
- **SDD implementer** — New "Code Organization" section (follow plan's file structure, report concerns about growing files) and "When You're in Over Your Head" escalation guidance
- **SDD code quality reviewer** — Now checks architecture, unit decomposition, plan conformance, and file growth
- **Spec/plan reviewers** — Architecture and file size added to review criteria
- **Scope assessment** — Brainstorming now assesses whether a project is too large for a single spec. Multi-subsystem requests are flagged early and decomposed into sub-projects, each with its own spec → plan → implementation cycle

**Subagent-driven development improvements**

- **Model selection** — Guidance for choosing model capability by task type: cheap models for mechanical implementation, standard for integration, capable for architecture and review
- **Implementer status protocol** — Subagents now report DONE, DONE_WITH_CONCERNS, BLOCKED, or NEEDS_CONTEXT. Controller handles each status appropriately: re-dispatching with more context, upgrading model capability, breaking tasks apart, or escalating to human

### Improvements

**Instruction priority hierarchy**

Added explicit priority ordering to using-superpowers:

1. User's explicit instructions (CLAUDE.md, AGENTS.md, direct requests) — highest priority
2. Superpowers skills — override default system behavior
3. Default system prompt — lowest priority

If CLAUDE.md or AGENTS.md says "don't use TDD" and a skill says "always use TDD," the user's instructions win.

**SUBAGENT-STOP gate**

Added `<SUBAGENT-STOP>` block to using-superpowers. Subagents dispatched for specific tasks now skip the skill instead of activating the 1% rule and invoking full skill workflows.

**Multi-platform improvements**

- Codex tool mapping moved to progressive disclosure reference file (`references/codex-tools.md`)
- Platform Adaptation pointer added so non-Claude-Code platforms can find tool equivalents
- Plan headers now address "agentic workers" instead of "Claude" specifically
- Collab feature requirement documented in `docs/README.codex.md`

**Writing-plans template updates**

- Plan steps now use checkbox syntax (`- [ ] **Step N:**`) for progress tracking
- Plan header references both subagent-driven-development and executing-plans with platform-aware routing

---

## v4.3.1 (2026-02-21)

### Added

**Cursor support**

Superpowers now works with Cursor's plugin system. Includes a `.cursor-plugin/plugin.json` manifest and Cursor-specific installation instructions in the README. The SessionStart hook output now includes an `additional_context` field alongside the existing `hookSpecificOutput.additionalContext` for Cursor hook compatibility.

### Fixed

**Windows: Restored polyglot wrapper for reliable hook execution (#518, #504, #491, #487, #466, #440)**

Claude Code's `.sh` auto-detection on Windows was prepending `bash` to the hook command, breaking execution. The fix:

- Renamed `session-start.sh` to `session-start` (extensionless) so auto-detection doesn't interfere
- Restored `run-hook.cmd` polyglot wrapper with multi-location bash discovery (standard Git for Windows paths, then PATH fallback)
- Exits silently if no bash is found rather than erroring
- On Unix, the wrapper runs the script directly via `exec bash`
- Uses POSIX-safe `dirname "$0"` path resolution (works on dash/sh, not just bash)

This fixes SessionStart failures on Windows with spaces in paths, missing WSL, `set -euo pipefail` fragility on MSYS, and backslash mangling.

## v4.3.0 (2026-02-12)

This fix should dramatically improve superpowers skills compliance and should reduce the chances of Claude entering its native plan mode unintentionally.

### Changed

**Brainstorming skill now enforces its workflow instead of describing it**

Models were skipping the design phase and jumping straight to implementation skills like frontend-design, or collapsing the entire brainstorming process into a single text block. The skill now uses hard gates, a mandatory checklist, and a graphviz process flow to enforce compliance:

- `<HARD-GATE>`: no implementation skills, code, or scaffolding until design is presented and user approves
- Explicit checklist (6 items) that must be created as tasks and completed in order
- Graphviz process flow with `writing-plans` as the only valid terminal state
- Anti-pattern callout for "this is too simple to need a design" — the exact rationalization models use to skip the process
- Design section sizing based on section complexity, not project complexity

**Using-superpowers workflow graph intercepts EnterPlanMode**

Added an `EnterPlanMode` intercept to the skill flow graph. When the model is about to enter Claude's native plan mode, it checks whether brainstorming has happened and routes through the brainstorming skill instead. Plan mode is never entered.

### Fixed

**SessionStart hook now runs synchronously**

Changed `async: true` to `async: false` in hooks.json. When async, the hook could fail to complete before the model's first turn, meaning using-superpowers instructions weren't in context for the first message.

## v4.2.0 (2026-02-05)

### Breaking Changes

**Codex: Replaced bootstrap CLI with native skill discovery**

The `superpowers-codex` bootstrap CLI, Windows `.cmd` wrapper, and related bootstrap content file have been removed. Codex now uses native skill discovery via `~/.agents/skills/superpowers/` symlink, so the old `use_skill`/`find_skills` CLI tools are no longer needed.

Installation is now just clone + symlink (documented in INSTALL.md). No Node.js dependency required. The old `~/.codex/skills/` path is deprecated.

### Fixes

**Windows: Fixed Claude Code 2.1.x hook execution (#331)**

Claude Code 2.1.x changed how hooks execute on Windows: it now auto-detects `.sh` files in commands and prepends `bash`. This broke the polyglot wrapper pattern because `bash "run-hook.cmd" session-start.sh` tries to execute the `.cmd` file as a bash script.

Fix: hooks.json now calls session-start.sh directly. Claude Code 2.1.x handles the bash invocation automatically. Also added .gitattributes to enforce LF line endings for shell scripts (fixes CRLF issues on Windows checkout).

**Windows: SessionStart hook runs async to prevent terminal freeze (#404, #413, #414, #419)**

The synchronous SessionStart hook blocked the TUI from entering raw mode on Windows, freezing all keyboard input. Running the hook async prevents the freeze while still injecting superpowers context.

**Windows: Fixed O(n^2) `escape_for_json` performance**

The character-by-character loop using `${input:$i:1}` was O(n^2) in bash due to substring copy overhead. On Windows Git Bash this took 60+ seconds. Replaced with bash parameter substitution (`${s//old/new}`) which runs each pattern as a single C-level pass — 7x faster on macOS, dramatically faster on Windows.

**Codex: Fixed Windows/PowerShell invocation (#285, #243)**

- Windows doesn't respect shebangs, so directly invoking the extensionless `superpowers-codex` script triggered an "Open with" dialog. All invocations now prefixed with `node`.
- Fixed `~/` path expansion on Windows — PowerShell doesn't expand `~` when passed as an argument to `node`. Changed to `$HOME` which expands correctly in both bash and PowerShell.

**Codex: Fixed path resolution in installer**

Used `fileURLToPath()` instead of manual URL pathname parsing to correctly handle paths with spaces and special characters on all platforms.

**Codex: Fixed stale skills path in writing-skills**

Updated `~/.codex/skills/` reference (deprecated) to `~/.agents/skills/` for native discovery.

### Improvements

**Worktree isolation now required before implementation**

Added `using-git-worktrees` as a required skill for both `subagent-driven-development` and `executing-plans`. Implementation workflows now explicitly require setting up an isolated worktree before starting work, preventing accidental work directly on main.

**Main branch protection softened to require explicit consent**

Instead of prohibiting main branch work entirely, the skills now allow it with explicit user consent. More flexible while still ensuring users are aware of the implications.

**Simplified installation verification**

Removed `/help` command check and specific slash command list from verification steps. Skills are primarily invoked by describing what you want to do, not by running specific commands.

**Codex: Clarified subagent tool mapping in bootstrap**

Improved documentation of how Codex tools map to Claude Code equivalents for subagent workflows.

### Tests

- Added worktree requirement test for subagent-driven-development
- Added main branch red flag warning test
- Fixed case sensitivity in skill recognition test assertions

---

## v4.1.1 (2026-01-23)

### Fixes

**OpenCode: Standardized on `plugins/` directory per official docs (#343)**

OpenCode's official documentation uses `~/.config/opencode/plugins/` (plural). Our docs previously used `plugin/` (singular). While OpenCode accepts both forms, we've standardized on the official convention to avoid confusion.

Changes:

- Renamed `.opencode/plugin/` to `.opencode/plugins/` in repo structure
- Updated all installation docs (INSTALL.md, README.opencode.md) across all platforms
- Updated test scripts to match

**OpenCode: Fixed symlink instructions (#339, #342)**

- Added explicit `rm` before `ln -s` (fixes "file already exists" errors on reinstall)
- Added missing skills symlink step that was absent from INSTALL.md
- Updated from deprecated `use_skill`/`find_skills` to native `skill` tool references

---

## v4.1.0 (2026-01-23)

### Breaking Changes

**OpenCode: Switched to native skills system**

Superpowers for OpenCode now uses OpenCode's native `skill` tool instead of custom `use_skill`/`find_skills` tools. This is a cleaner integration that works with OpenCode's built-in skill discovery.

**Migration required:** Skills must be symlinked to `~/.config/opencode/skills/superpowers/` (see updated installation docs).

### Fixes

**OpenCode: Fixed agent reset on session start (#226)**

The previous bootstrap injection method using `session.prompt({ noReply: true })` caused OpenCode to reset the selected agent to "build" on first message. Now uses `experimental.chat.system.transform` hook which modifies the system prompt directly without side effects.

**OpenCode: Fixed Windows installation (#232)**

- Removed dependency on `skills-core.js` (eliminates broken relative imports when file is copied instead of symlinked)
- Added comprehensive Windows installation docs for cmd.exe, PowerShell, and Git Bash
- Documented proper symlink vs junction usage for each platform

**Claude Code: Fixed Windows hook execution for Claude Code 2.1.x**

Claude Code 2.1.x changed how hooks execute on Windows: it now auto-detects `.sh` files in commands and prepends `bash` . This broke the polyglot wrapper pattern because `bash "run-hook.cmd" session-start.sh` tries to execute the .cmd file as a bash script.

Fix: hooks.json now calls session-start.sh directly. Claude Code 2.1.x handles the bash invocation automatically. Also added .gitattributes to enforce LF line endings for shell scripts (fixes CRLF issues on Windows checkout).

---

## v4.0.3 (2025-12-26)

### Improvements

**Strengthened using-superpowers skill for explicit skill requests**

Addressed a failure mode where Claude would skip invoking a skill even when the user explicitly requested it by name (e.g., "subagent-driven-development, please"). Claude would think "I know what that means" and start working directly instead of loading the skill.

Changes:

- Updated "The Rule" to say "Invoke relevant or requested skills" instead of "Check for skills" - emphasizing active invocation over passive checking
- Added "BEFORE any response or action" - the original wording only mentioned "response" but Claude would sometimes take action without responding first
- Added reassurance that invoking a wrong skill is okay - reduces hesitation
- Added new red flag: "I know what that means" → Knowing the concept ≠ using the skill

**Added explicit skill request tests**

New test suite in `tests/explicit-skill-requests/` that verifies Claude correctly invokes skills when users request them by name. Includes single-turn and multi-turn test scenarios.

## v4.0.2 (2025-12-23)

### Fixes

**Slash commands now user-only**

Added `disable-model-invocation: true` to all three slash commands (`/brainstorm`, `/execute-plan`, `/write-plan`). Claude can no longer invoke these commands via the Skill tool—they're restricted to manual user invocation only.

The underlying skills (`superpowers:brainstorming`, `superpowers:executing-plans`, `superpowers:writing-plans`) remain available for Claude to invoke autonomously. This change prevents confusion when Claude would invoke a command that just redirects to a skill anyway.

## v4.0.1 (2025-12-23)

### Fixes

**Clarified how to access skills in Claude Code**

Fixed a confusing pattern where Claude would invoke a skill via the Skill tool, then try to Read the skill file separately. The `using-superpowers` skill now explicitly states that the Skill tool loads skill content directly—no need to read files.

- Added "How to Access Skills" section to `using-superpowers`
- Changed "read the skill" → "invoke the skill" in instructions
- Updated slash commands to use fully qualified skill names (e.g., `superpowers:brainstorming`)

**Added GitHub thread reply guidance to receiving-code-review** (h/t @ralphbean)

Added a note about replying to inline review comments in the original thread rather than as top-level PR comments.

**Added automation-over-documentation guidance to writing-skills** (h/t @EthanJStark)

Added guidance that mechanical constraints should be automated, not documented—save skills for judgment calls.

## v4.0.0 (2025-12-17)

### New Features

**Two-stage code review in subagent-driven-development**

Subagent workflows now use two separate review stages after each task:

1. **Spec compliance review** - Skeptical reviewer verifies implementation matches spec exactly. Catches missing requirements AND over-building. Won't trust implementer's report—reads actual code.
2. **Code quality review** - Only runs after spec compliance passes. Reviews for clean code, test coverage, maintainability.

This catches the common failure mode where code is well-written but doesn't match what was requested. Reviews are loops, not one-shot: if reviewer finds issues, implementer fixes them, then reviewer checks again.

Other subagent workflow improvements:

- Controller provides full task text to workers (not file references)
- Workers can ask clarifying questions before AND during work
- Self-review checklist before reporting completion
- Plan read once at start, extracted to TodoWrite

New prompt templates in `skills/subagent-driven-development/`:

- `implementer-prompt.md` - Includes self-review checklist, encourages questions
- `spec-reviewer-prompt.md` - Skeptical verification against requirements
- `code-quality-reviewer-prompt.md` - Standard code review

**Debugging techniques consolidated with tools**

`systematic-debugging` now bundles supporting techniques and tools:

- `root-cause-tracing.md` - Trace bugs backward through call stack
- `defense-in-depth.md` - Add validation at multiple layers
- `condition-based-waiting.md` - Replace arbitrary timeouts with condition polling
- `find-polluter.sh` - Bisection script to find which test creates pollution
- `condition-based-waiting-example.ts` - Complete implementation from real debugging session

**Testing anti-patterns reference**

`test-driven-development` now includes `testing-anti-patterns.md` covering:

- Testing mock behavior instead of real behavior
- Adding test-only methods to production classes
- Mocking without understanding dependencies
- Incomplete mocks that hide structural assumptions

**Skill test infrastructure**

Three new test frameworks for validating skill behavior:

`tests/skill-triggering/` - Validates skills trigger from naive prompts without explicit naming. Tests 6 skills to ensure descriptions alone are sufficient.

`tests/claude-code/` - Integration tests using `claude -p` for headless testing. Verifies skill usage via session transcript (JSONL) analysis. Includes `analyze-token-usage.py` for cost tracking.

`tests/subagent-driven-dev/` - End-to-end workflow validation with two complete test projects:

- `go-fractals/` - CLI tool with Sierpinski/Mandelbrot (10 tasks)
- `svelte-todo/` - CRUD app with localStorage and Playwright (12 tasks)

### Major Changes

**DOT flowcharts as executable specifications**

Rewrote key skills using DOT/GraphViz flowcharts as the authoritative process definition. Prose becomes supporting content.

**The Description Trap** (documented in `writing-skills`): Discovered that skill descriptions override flowchart content when descriptions contain workflow summaries. Claude follows the short description instead of reading the detailed flowchart. Fix: descriptions must be trigger-only ("Use when X") with no process details.

**Skill priority in using-superpowers**

When multiple skills apply, process skills (brainstorming, debugging) now explicitly come before implementation skills. "Build X" triggers brainstorming first, then domain skills.

**brainstorming trigger strengthened**

Description changed to imperative: "You MUST use this before any creative work—creating features, building components, adding functionality, or modifying behavior."

### Breaking Changes

**Skill consolidation** - Six standalone skills merged:

- `root-cause-tracing`, `defense-in-depth`, `condition-based-waiting` → bundled in `systematic-debugging/`
- `testing-skills-with-subagents` → bundled in `writing-skills/`
- `testing-anti-patterns` → bundled in `test-driven-development/`
- `sharing-skills` removed (obsolete)

### Other Improvements

- **render-graphs.js** - Tool to extract DOT diagrams from skills and render to SVG
- **Rationalizations table** in using-superpowers - Scannable format including new entries: "I need more context first", "Let me explore first", "This feels productive"
- **docs/testing.md** - Guide to testing skills with Claude Code integration tests

---

## v3.6.2 (2025-12-03)

### Fixed

- **Linux Compatibility**: Fixed polyglot hook wrapper (`run-hook.cmd`) to use POSIX-compliant syntax
  - Replaced bash-specific `${BASH_SOURCE[0]:-$0}` with standard `$0` on line 16
  - Resolves "Bad substitution" error on Ubuntu/Debian systems where `/bin/sh` is dash
  - Fixes #141

---

## v3.5.1 (2025-11-24)

### Changed

- **OpenCode Bootstrap Refactor**: Switched from `chat.message` hook to `session.created` event for bootstrap injection
  - Bootstrap now injects at session creation via `session.prompt()` with `noReply: true`
  - Explicitly tells the model that using-superpowers is already loaded to prevent redundant skill loading
  - Consolidated bootstrap content generation into shared `getBootstrapContent()` helper
  - Cleaner single-implementation approach (removed fallback pattern)

---

## v3.5.0 (2025-11-23)

### Added

- **OpenCode Support**: Native JavaScript plugin for OpenCode.ai
  - Custom tools: `use_skill` and `find_skills`
  - Message insertion pattern for skill persistence across context compaction
  - Automatic context injection via chat.message hook
  - Auto re-injection on session.compacted events
  - Three-tier skill priority: project > personal > superpowers
  - Project-local skills support (`.opencode/skills/`)
  - Shared core module (`lib/skills-core.js`) for code reuse with Codex
  - Automated test suite with proper isolation (`tests/opencode/`)
  - Platform-specific documentation (`docs/platforms/opencode.md`, `docs/platforms/codex.md`)

### Changed

- **Refactored Codex Implementation**: Now uses shared `lib/skills-core.js` ES module
  - Eliminates code duplication between Codex and OpenCode
  - Single source of truth for skill discovery and parsing
  - Codex successfully loads ES modules via Node.js interop
- **Improved Documentation**: Rewrote README to explain problem/solution clearly
  - Removed duplicate sections and conflicting information
  - Added complete workflow description (brainstorm → plan → execute → finish)
  - Simplified platform installation instructions
  - Emphasized skill-checking protocol over automatic activation claims

---

## v3.4.1 (2025-10-31)

### Improvements

- Optimized superpowers bootstrap to eliminate redundant skill execution. The `using-superpowers` skill content is now provided directly in session context, with clear guidance to use the Skill tool only for other skills. This reduces overhead and prevents the confusing loop where agents would execute `using-superpowers` manually despite already having the content from session start.

## v3.4.0 (2025-10-30)

### Improvements

- Simplified `brainstorming` skill to return to original conversational vision. Removed heavyweight 6-phase process with formal checklists in favor of natural dialogue: ask questions one at a time, then present design in 200-300 word sections with validation. Keeps documentation and implementation handoff features.

## v3.3.1 (2025-10-28)

### Improvements

- Updated `brainstorming` skill to require autonomous recon before questioning, encourage recommendation-driven decisions, and prevent agents from delegating prioritization back to humans.
- Applied writing clarity improvements to `brainstorming` skill following Strunk's "Elements of Style" principles (omitted needless words, converted negative to positive form, improved parallel construction).

### Bug Fixes

- Clarified `writing-skills` guidance so it points to the correct agent-specific personal skill directories (`~/.claude/skills` for Claude Code, `~/.codex/skills` for Codex).

## v3.3.0 (2025-10-28)

### New Features

**Experimental Codex Support**

- Added unified `superpowers-codex` script with bootstrap/use-skill/find-skills commands
- Cross-platform Node.js implementation (works on Windows, macOS, Linux)
- Namespaced skills: `superpowers:skill-name` for superpowers skills, `skill-name` for personal
- Personal skills override superpowers skills when names match
- Clean skill display: shows name/description without raw frontmatter
- Helpful context: shows supporting files directory for each skill
- Tool mapping for Codex: TodoWrite→update_plan, subagents→manual fallback, etc.
- Bootstrap integration with minimal AGENTS.md for automatic startup
- Complete installation guide and bootstrap instructions specific to Codex

**Key differences from Claude Code integration:**

- Single unified script instead of separate tools
- Tool substitution system for Codex-specific equivalents
- Simplified subagent handling (manual work instead of delegation)
- Updated terminology: "Superpowers skills" instead of "Core skills"

### Files Added

- `.codex/INSTALL.md` - Installation guide for Codex users
- `.codex/superpowers-bootstrap.md` - Bootstrap instructions with Codex adaptations
- `.codex/superpowers-codex` - Unified Node.js executable with all functionality

**Note:** Codex support is experimental. The integration provides core superpowers functionality but may require refinement based on user feedback.

## v3.2.3 (2025-10-23)

### Improvements

**Updated using-superpowers skill to use Skill tool instead of Read tool**

- Changed skill invocation instructions from Read tool to Skill tool
- Updated description: "using Read tool" → "using Skill tool"
- Updated step 3: "Use the Read tool" → "Use the Skill tool to read and run"
- Updated rationalization list: "Read the current version" → "Run the current version"

The Skill tool is the proper mechanism for invoking skills in Claude Code. This update corrects the bootstrap instructions to guide agents toward the correct tool.

### Files Changed

- Updated: `skills/using-superpowers/SKILL.md` - Changed tool references from Read to Skill

## v3.2.2 (2025-10-21)

### Improvements

**Strengthened using-superpowers skill against agent rationalization**

- Added EXTREMELY-IMPORTANT block with absolute language about mandatory skill checking
  - "If even 1% chance a skill applies, you MUST read it"
  - "You do not have a choice. You cannot rationalize your way out."
- Added MANDATORY FIRST RESPONSE PROTOCOL checklist
  - 5-step process agents must complete before any response
  - Explicit "responding without this = failure" consequence
- Added Common Rationalizations section with 8 specific evasion patterns
  - "This is just a simple question" → WRONG
  - "I can check files quickly" → WRONG
  - "Let me gather information first" → WRONG
  - Plus 5 more common patterns observed in agent behavior

These changes address observed agent behavior where they rationalize around skill usage despite clear instructions. The forceful language and pre-emptive counter-arguments aim to make non-compliance harder.

### Files Changed

- Updated: `skills/using-superpowers/SKILL.md` - Added three layers of enforcement to prevent skill-skipping rationalization

## v3.2.1 (2025-10-20)

### New Features

**Code reviewer agent now included in plugin**

- Added `superpowers:code-reviewer` agent to plugin's `agents/` directory
- Agent provides systematic code review against plans and coding standards
- Previously required users to have personal agent configuration
- All skill references updated to use namespaced `superpowers:code-reviewer`
- Fixes #55

### Files Changed

- New: `agents/code-reviewer.md` - Agent definition with review checklist and output format
- Updated: `skills/requesting-code-review/SKILL.md` - References to `superpowers:code-reviewer`
- Updated: `skills/subagent-driven-development/SKILL.md` - References to `superpowers:code-reviewer`

## v3.2.0 (2025-10-18)

### New Features

**Design documentation in brainstorming workflow**

- Added Phase 4: Design Documentation to brainstorming skill
- Design documents now written to `docs/superpowers-prepared/specs/YYYY-MM-DD-<topic>-design.md` before implementation
- Restores functionality from original brainstorming command that was lost during skill conversion
- Documents written before worktree setup and implementation planning
- Tested with subagent to verify compliance under time pressure

### Breaking Changes

**Skill reference namespace standardization**

- All internal skill references now use `superpowers:` namespace prefix
- Updated format: `superpowers:test-driven-development` (previously just `test-driven-development`)
- Affects all REQUIRED SUB-SKILL, RECOMMENDED SUB-SKILL, and REQUIRED BACKGROUND references
- Aligns with how skills are invoked using the Skill tool
- Files updated: brainstorming, executing-plans, subagent-driven-development, systematic-debugging, testing-skills-with-subagents, writing-plans, writing-skills

### Improvements

**Design vs implementation plan naming**

- Design documents use `-design.md` suffix to prevent filename collisions
- Implementation plans continue using existing `YYYY-MM-DD-<feature-name>.md` format
- Design specs stored in `docs/superpowers-prepared/specs/`, implementation plans in `docs/superpowers-prepared/plans/`

## v3.1.1 (2025-10-17)

### Bug Fixes

- **Fixed command syntax in README** (#44) - Updated all command references to use correct namespaced syntax (`/superpowers:brainstorm` instead of `/brainstorm`). Plugin-provided commands are automatically namespaced by Claude Code to avoid conflicts between plugins.

## v3.1.0 (2025-10-17)

### Breaking Changes

**Skill names standardized to lowercase**

- All skill frontmatter `name:` fields now use lowercase kebab-case matching directory names
- Examples: `brainstorming`, `test-driven-development`, `using-git-worktrees`
- All skill announcements and cross-references updated to lowercase format
- This ensures consistent naming across directory names, frontmatter, and documentation

### New Features

**Enhanced brainstorming skill**

- Added Quick Reference table showing phases, activities, and tool usage
- Added copyable workflow checklist for tracking progress
- Added decision flowchart for when to revisit earlier phases
- Added comprehensive AskUserQuestion tool guidance with concrete examples
- Added "Question Patterns" section explaining when to use structured vs open-ended questions
- Restructured Key Principles as scannable table

**Anthropic best practices integration**

- Added `skills/writing-skills/anthropic-best-practices.md` - Official Anthropic skill authoring guide
- Referenced in writing-skills SKILL.md for comprehensive guidance
- Provides patterns for progressive disclosure, workflows, and evaluation

### Improvements

**Skill cross-reference clarity**

- All skill references now use explicit requirement markers:
  - `**REQUIRED BACKGROUND:`** - Prerequisites you must understand
  - `**REQUIRED SUB-SKILL:**` - Skills that must be used in workflow
  - `**Complementary skills:**` - Optional but helpful related skills
- Removed old path format (`skills/collaboration/X` → just `X`)
- Updated Integration sections with categorized relationships (Required vs Complementary)
- Updated cross-reference documentation with best practices

**Alignment with Anthropic best practices**

- Fixed description grammar and voice (fully third-person)
- Added Quick Reference tables for scanning
- Added workflow checklists Claude can copy and track
- Appropriate use of flowcharts for non-obvious decision points
- Improved scannable table formats
- All skills well under 500-line recommendation

### Bug Fixes

- **Re-added missing command redirects** - Restored `commands/brainstorm.md` and `commands/write-plan.md` that were accidentally removed in v3.0 migration
- Fixed `defense-in-depth` name mismatch (was `Defense-in-Depth-Validation`)
- Fixed `receiving-code-review` name mismatch (was `Code-Review-Reception`)
- Fixed `commands/brainstorm.md` reference to correct skill name
- Removed references to non-existent related skills

### Documentation

**writing-skills improvements**

- Updated cross-referencing guidance with explicit requirement markers
- Added reference to Anthropic's official best practices
- Improved examples showing proper skill reference format

## v3.0.1 (2025-10-16)

### Changes

We now use Anthropic's first-party skills system!

## v2.0.2 (2025-10-12)

### Bug Fixes

- **Fixed false warning when local skills repo is ahead of upstream** - The initialization script was incorrectly warning "New skills available from upstream" when the local repository had commits ahead of upstream. The logic now correctly distinguishes between three git states: local behind (should update), local ahead (no warning), and diverged (should warn).

## v2.0.1 (2025-10-12)

### Bug Fixes

- **Fixed session-start hook execution in plugin context** (#8, PR #9) - The hook was failing silently with "Plugin hook error" preventing skills context from loading. Fixed by:
  - Using `${BASH_SOURCE[0]:-$0}` fallback when BASH_SOURCE is unbound in Claude Code's execution context
  - Adding `|| true` to handle empty grep results gracefully when filtering status flags

---

# Superpowers v2.0.0 Release Notes

## Overview

Superpowers v2.0 makes skills more accessible, maintainable, and community-driven through a major architectural shift.

The headline change is **skills repository separation**: all skills, scripts, and documentation have moved from the plugin into a dedicated repository ([obra/superpowers-skills](https://github.com/obra/superpowers-skills)). This transforms superpowers from a monolithic plugin into a lightweight shim that manages a local clone of the skills repository. Skills auto-update on session start. Users fork and contribute improvements via standard git workflows. The skills library versions independently from the plugin.

Beyond infrastructure, this release adds nine new skills focused on problem-solving, research, and architecture. We rewrote the core **using-skills** documentation with imperative tone and clearer structure, making it easier for Claude to understand when and how to use skills. **find-skills** now outputs paths you can paste directly into the Read tool, eliminating friction in the skills discovery workflow.

Users experience seamless operation: the plugin handles cloning, forking, and updating automatically. Contributors find the new architecture makes improving and sharing skills trivial. This release lays the foundation for skills to evolve rapidly as a community resource.

## Breaking Changes

### Skills Repository Separation

**The biggest change:** Skills no longer live in the plugin. They've been moved to a separate repository at [obra/superpowers-skills](https://github.com/obra/superpowers-skills).

**What this means for you:**

- **First install:** Plugin automatically clones skills to `~/.config/superpowers/skills/`
- **Forking:** During setup, you'll be offered the option to fork the skills repo (if `gh` is installed)
- **Updates:** Skills auto-update on session start (fast-forward when possible)
- **Contributing:** Work on branches, commit locally, submit PRs to upstream
- **No more shadowing:** Old two-tier system (personal/core) replaced with single-repo branch workflow

**Migration:**

If you have an existing installation:

1. Your old `~/.config/superpowers/.git` will be backed up to `~/.config/superpowers/.git.bak`
2. Old skills will be backed up to `~/.config/superpowers/skills.bak`
3. Fresh clone of obra/superpowers-skills will be created at `~/.config/superpowers/skills/`

### Removed Features

- **Personal superpowers overlay system** - Replaced with git branch workflow
- **setup-personal-superpowers hook** - Replaced by initialize-skills.sh

## New Features

### Skills Repository Infrastructure

**Automatic Clone & Setup** (`lib/initialize-skills.sh`)

- Clones obra/superpowers-skills on first run
- Offers fork creation if GitHub CLI is installed
- Sets up upstream/origin remotes correctly
- Handles migration from old installation

**Auto-Update**

- Fetches from tracking remote on every session start
- Auto-merges with fast-forward when possible
- Notifies when manual sync needed (branch diverged)
- Uses pulling-updates-from-skills-repository skill for manual sync

### New Skills

**Problem-Solving Skills** (`skills/problem-solving/`)

- **collision-zone-thinking** - Force unrelated concepts together for emergent insights
- **inversion-exercise** - Flip assumptions to reveal hidden constraints
- **meta-pattern-recognition** - Spot universal principles across domains
- **scale-game** - Test at extremes to expose fundamental truths
- **simplification-cascades** - Find insights that eliminate multiple components
- **when-stuck** - Dispatch to right problem-solving technique

**Research Skills** (`skills/research/`)

- **tracing-knowledge-lineages** - Understand how ideas evolved over time

**Architecture Skills** (`skills/architecture/`)

- **preserving-productive-tensions** - Keep multiple valid approaches instead of forcing premature resolution

### Skills Improvements

**using-skills (formerly getting-started)**

- Renamed from getting-started to using-skills
- Complete rewrite with imperative tone (v4.0.0)
- Front-loaded critical rules
- Added "Why" explanations for all workflows
- Always includes /SKILL.md suffix in references
- Clearer distinction between rigid rules and flexible patterns

**writing-skills**

- Cross-referencing guidance moved from using-skills
- Added token efficiency section (word count targets)
- Improved CSO (Claude Search Optimization) guidance

**sharing-skills**

- Updated for new branch-and-PR workflow (v2.0.0)
- Removed personal/core split references

**pulling-updates-from-skills-repository** (new)

- Complete workflow for syncing with upstream
- Replaces old "updating-skills" skill

### Tools Improvements

**find-skills**

- Now outputs full paths with /SKILL.md suffix
- Makes paths directly usable with Read tool
- Updated help text

**skill-run**

- Moved from scripts/ to skills/using-skills/
- Improved documentation

### Plugin Infrastructure

**Session Start Hook**

- Now loads from skills repository location
- Shows full skills list at session start
- Prints skills location info
- Shows update status (updated successfully / behind upstream)
- Moved "skills behind" warning to end of output

**Environment Variables**

- `SUPERPOWERS_SKILLS_ROOT` set to `~/.config/superpowers/skills`
- Used consistently throughout all paths

## Bug Fixes

- Fixed duplicate upstream remote addition when forking
- Fixed find-skills double "skills/" prefix in output
- Removed obsolete setup-personal-superpowers call from session-start
- Fixed path references throughout hooks and commands

## Documentation

### README

- Updated for new skills repository architecture
- Prominent link to superpowers-skills repo
- Updated auto-update description
- Fixed skill names and references
- Updated Meta skills list

### Testing Documentation

- Added comprehensive testing checklist (`docs/TESTING-CHECKLIST.md`)
- Created local marketplace config for testing
- Documented manual testing scenarios

## Technical Details

### File Changes

**Added:**

- `lib/initialize-skills.sh` - Skills repo initialization and auto-update
- `docs/TESTING-CHECKLIST.md` - Manual testing scenarios
- `.claude-plugin/marketplace.json` - Local testing config

**Removed:**

- `skills/` directory (82 files) - Now in obra/superpowers-skills
- `scripts/` directory - Now in obra/superpowers-skills/skills/using-skills/
- `hooks/setup-personal-superpowers.sh` - Obsolete

**Modified:**

- `hooks/session-start.sh` - Use skills from ~/.config/superpowers/skills
- `commands/brainstorm.md` - Updated paths to SUPERPOWERS_SKILLS_ROOT
- `commands/write-plan.md` - Updated paths to SUPERPOWERS_SKILLS_ROOT
- `commands/execute-plan.md` - Updated paths to SUPERPOWERS_SKILLS_ROOT
- `README.md` - Complete rewrite for new architecture

### Commit History

This release includes:

- 20+ commits for skills repository separation
- PR #1: Amplifier-inspired problem-solving and research skills
- PR #2: Personal superpowers overlay system (later replaced)
- Multiple skill refinements and documentation improvements

## Upgrade Instructions

### Fresh Install

```bash
# In Claude Code
/plugin marketplace add obra/superpowers-marketplace
/plugin install superpowers@superpowers-marketplace
```

The plugin handles everything automatically.

### Upgrading from v1.x

1. **Backup your personal skills** (if you have any):
  ```bash
   cp -r ~/.config/superpowers/skills ~/superpowers-skills-backup
  ```
2. **Update the plugin:**
  ```bash
   /plugin update superpowers
  ```
3. **On next session start:**
  - Old installation will be backed up automatically
  - Fresh skills repo will be cloned
  - If you have GitHub CLI, you'll be offered the option to fork
4. **Migrate personal skills** (if you had any):
  - Create a branch in your local skills repo
  - Copy your personal skills from backup
  - Commit and push to your fork
  - Consider contributing back via PR

## What's Next

### For Users

- Explore the new problem-solving skills
- Try the branch-based workflow for skill improvements
- Contribute skills back to the community

### For Contributors

- Skills repository is now at [https://github.com/obra/superpowers-skills](https://github.com/obra/superpowers-skills)
- Fork → Branch → PR workflow
- See skills/meta/writing-skills/SKILL.md for TDD approach to documentation

## Known Issues

None at this time.

## Credits

- Problem-solving skills inspired by Amplifier patterns
- Community contributions and feedback
- Extensive testing and iteration on skill effectiveness

---

**Full Changelog:** [https://github.com/obra/superpowers/compare/dd013f6...main](https://github.com/obra/superpowers/compare/dd013f6...main)
**Skills Repository:** [https://github.com/obra/superpowers-skills](https://github.com/obra/superpowers-skills)
**Issues:** [https://github.com/obra/superpowers/issues](https://github.com/obra/superpowers/issues)
