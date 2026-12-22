# The Written Design

<!-- [fork] --> Part of superpowers-prepared:brainstorming. Read it when you are
about to write the design doc, short or full. The unmarked text is the
upstream's; it lives here to keep SKILL.md under the 20,000 bytes that survive
a compaction.

Write a plain document a talented builder in the domain could plan
from without going back to your human partner. Cover:

- intent and the why
- goals, non-goals, anti-goals
- constraints <!-- [fork] --> (including the harness documents that govern
  this work, as paths)
- approaches (see Size the Work in SKILL.md)
- the parts of the how they decided, as they decided them
- what's left to the builder

For a small change, the short design covers the same points in a line
or two each and goes straight to your human partner, without the
builder check.

<!-- [fork] -->
**Failure-mode check.** Before you write it up, try to break the approach
they picked: the top 2-3 ways it fails or misses a case they care about. A
critical one changes the direction, and you tell them; a minor one goes in
as a non-goal.

**Where it goes:** in a software repo,
`docs/superpowers-prepared/specs/YYYY-MM-DD-<topic>-design.md`, committed by
path so nothing else already staged goes in with it:
`git add -- "<path>" && git commit -m "<message>" -- "<path>"`.
Otherwise, pick a sensible place and say where. Your human partner's
preferences override both.

<!-- [fork] -->
**The envelope.** When the change touches a query filter, a native query, a
calculation, or a regulatory export, add at most five lines to the short
design doc, or to the message when you show the change whole: the invariants
it preserves (with source) and its blast radius (who consumes what changes,
with the search command and its count). A business rule you had to guess is
a question, never a default.

**Builder check** (for a project): dispatch a fresh subagent with
[builder-check-prompt.md](../builder-check-prompt.md). When you tell your human
partner you're writing it up, say a reviewer will read it first and you
may come back once with a few questions. Don't hand over the document
until the check is back. Sort what the builder asks into three piles:

- **Answered already** by the conversation or the project: put the answer
  in the document.
- **Minor:** a sensible builder could settle it without changing what gets
  built. Settle it yourself and mark it in the document as your call.
- **Theirs:** only your human partner can answer it, and the answer changes
  what gets built.

Bring the "theirs" pile in one message, most important first. Update the
document with their answers, then hand it over with a short list of the
calls you made so they can check those while reading. That's the only
round of questions the check produces. Without a subagent tool, read the
document as that builder yourself.
