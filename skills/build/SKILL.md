---
name: build
description: Execute an approved plan task by task - code and tests together, the narrowest check after each task, the gates at the end, one commit, the guides corrected - and stop at the handoff to the walker. Use when the user asks to build, implement or execute a plan, or says a plan is approved. Skip when there is no approved plan (run plan first, or just make the change if it is a few lines), and for proving the result (that is walk).
argument-hint: "[plan path - default the newest approved plan]"
---

# Build an approved plan

## 0. Before the first edit

1. Read the plan. `status` must be `approved`. If not, stop and say so.
2. Check live state: the branch is current with the main branch, and the files the plan names
   still look as the plan says. A mismatch: report it before you build on it.
3. Claim the WI: `item start <n>` ([item](../item/SKILL.md)). Skip this step if the WI is
   already `In progress` for you or for the night run that started you.
4. Read the guide of each module you will touch.

## 1. Task by task

For each task, top to bottom:

1. Make the change and its test together. For a behaviour, write the test first and see it fail.
2. Run the task's check. Paste the tail of the output into the plan's Execution log.
3. Flip `- [ ]` to `- [x]`.

A divergence the plan does not cover: stop, write it in the Execution log with the options, and
ask. Small and inside the scope: decide, log it, go on.

## 2. While building

- A new operation or module: use [module](../module/SKILL.md).
- A look the design system lacks: add a variant on the component. Never restyle at the call
  site ([design system](../../docs/design-system.md)).
- A bug or debt outside the scope: write a [handoff](../handoff/SKILL.md). Do not fix it inline.
- A deliberate shortcut: a comment at the code that names its ceiling, and a handoff.
- Never weaken a gate to get to green (p-06).

## 3. Finish

1. Correct each guide the change made wrong: a new recipe step, a moved path, the module table.
2. Run `sh scripts/gates.sh`. Paste the summary. Every gate, unfiltered.
3. One conventional commit for the WI. Stage named paths.
4. Fill the Execution log: files changed, each "Done when" line with its test name.
5. Hand over to a walker: [walk](../walk/SKILL.md). **Do not walk your own work** (p-08).

## 4. Report

The first sentence says what is built. Then: the gate summary, the table of "Done when" lines
and tests, the handoffs you wrote, and what waits for the walk and the review. Do not say
"done": done is gates green, the walk passed and the review `SHIP` ([proof](../../docs/proof.md)).
