---
name: plan
description: Write a reviewed plan (no code) for one Work Item or one handoff - scope, a row of proof for each "Done when" line, ordered tasks with a check each, risk and rollback - then have a fresh agent review it cold. Use when the user asks to plan a change, before any change that touches more than a few files, and at the start of building a Ready Work Item. Skip for a change of a few lines, for building an approved plan (that is build), and for product questions about a feature (that is shape).
argument-hint: "<Work Item number | handoff path | goal>"
---

# Plan a change

Output: one file, `.agents/plans/<date>-<slug>.md`, from
[the plan template](../../templates/plan.md). It is gitignored and local. Write it in the main
checkout, not in a worktree.

## 1. Understand

1. Read the WI and every item it links. The "Done when" lines are the definition of done.
2. A `feature` with no `## Shape`: offer [shape](../shape/SKILL.md) first.
3. Read the guide of each module the change touches, then only the files those guides name.
4. Trace the use case: entry → the module's door → the operation → persistence → side effects.
   Say where the new code sits.

## 2. Decide

- **Name each border you cross.** Reaching into a module any way but its door is a design
  change: stop and put it to the owner.
- **One owner per rule.** If the change needs a rule that exists, call it. Do not re-derive it.
- **Root cause first.** If the clean fix is in another module or layer, plan that as the main
  path. Show a cheap option and a correct option with costs when both exist; recommend the
  correct one.
- **Ask only what the WI leaves open**, one question at a time, with your recommendation first.
- An architecture decision the code cannot show gets ADR bullets in the plan. The owner approves.

## 3. Write

- § 2 maps **every** "Done when" line to a test (file and title by role and outcome) and a
  walk step. A line with no proof is a hole in the plan.
- Each task is one unit with the narrowest command that proves it.
- Order the tasks so the gates stay green after each one.
- Each fact appears once. Tables and short bullets.

## 4. Cold review

Start a fresh agent that has not seen this conversation. Give it the plan path and this list.
It edits nothing and returns `APPROVE` or `REVISE` with findings.

1. Every claim about the code is true: open each path the plan names.
2. Every "Done when" line has a test and a walk step.
3. Tasks are atomic, ordered and each has a check.
4. No task crosses a module border except through a door.
5. No task weakens a gate.
6. The plan is the smallest correct change: no speculative abstraction.

`REVISE`: apply the findings and review again, with a new agent, twice at most. A second
`REVISE` goes to the owner.

## 5. Approve

Show the owner the plan path, the scope in three lines and the open questions. Set
`status: approved` only on the owner's yes. Then offer [build](../build/SKILL.md).
