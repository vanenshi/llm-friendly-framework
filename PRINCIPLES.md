# Principles

Twelve rules that hold in every repository that uses this framework. Each has a stable ID. Cite
the ID in a review, a plan or a commit. IDs are append-only: never renumber, never reuse.

A project adds its own principles from `p-50` upward.

## p-01: Borders before instructions

"The code for X" is one folder. If it is not, no guide can attach to it, and every task reads
the whole repository. Fix the borders first, then write the guides. ([modules](docs/modules.md))

## p-02: A guide lives next to its code

The root `AGENTS.md` is an index. A rule that holds in one module lives in that module's guide,
and the agent loads it only when it works there. ([guides](docs/guides.md))

## p-03: Recipes before rules

The model already writes good code. A guide holds what the model cannot know: where things live
here, how a common change is made here, and what went wrong here before. No general coding rules.

## p-04: One home per fact

Every durable fact has one owning file. Every other file points at it. Trust order: code, then
tests, then documents. A statement without a pointer is a hint, not a source.
([documents](docs/documents.md))

## p-05: Prose does not fail a build

A rule that was broken twice becomes a gate. The sentence stays as the explanation; the machine
enforces it. One file lists every gate, and people, agents, hooks and CI all run that file.
([gates](docs/gates.md))

## p-06: Never weaken a gate

No skipped test, no raised threshold, no new suppression, no filtered output. A baseline count
only goes down. A red gate is the system working.

## p-07: Tests are the current truth

What the product does now is the test suite, not a document. Each "Done when" line of a Work Item
becomes a test whose title names who acts and what they get. ([proof](docs/proof.md))

## p-08: The builder does not grade its own work

A fresh agent reviews the plan. A fresh agent walks the product. A fresh agent reviews the diff.
None of them gets the builder's reasoning; each gets only the Work Item and the result.

## p-09: A claim is not evidence

A report, a label and "it passes" are claims. Evidence is a measurement at the exact commit: a
gate exit code, a test name, a screenshot that only the change can produce.

## p-10: Out of scope goes on paper

A bug or debt found in the middle of a task becomes a handoff or a Work Item. Never fix it inline,
never keep it in the chat. A deliberate shortcut names its ceiling at the code and in a handoff.

## p-11: Work state has one owner and one writer

The tracker holds the state of the work. One skill writes it. No label, file or chat message
carries a second copy. ([work](docs/work.md))

## p-12: Answer first, in plain words

A reply starts with the answer in one sentence. Evidence follows, then the decisions the reader
must make. Short sentences, one term for one thing. ([communication](docs/communication.md))
