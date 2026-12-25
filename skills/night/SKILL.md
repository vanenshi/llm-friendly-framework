---
name: night
description: Work a queue of Ready Work Items down unattended, overnight - each one gets a worker that plans it, has the plan reviewed cold, builds it, hands it to a separate walker that checks every "Done when" line in the running product, and ships it through its own change request; up to three workers run at once and each merge unblocks the items that waited on it. It never asks a person; a question it cannot settle parks that item and the run goes on. Use when the user asks to work items down overnight, while they sleep, unattended or without them. Skip for one Work Item the user is present for (run plan and build), for a timed poll, and for work that is not a Ready Work Item.
argument-hint: "[queue: a milestone, a label or a list of Work Item numbers - default every Ready item]"
---

# Work a queue down overnight

## The owner's standing brief

Every `Ready` Work Item (WI) is already approved as product. Take each one through plan, cold
review, build, walk, review and merge, in parallel where the blockers allow, without asking
anyone. Keep questions for the morning. Do as much as the night allows.

If a rule below conflicts with this brief, this file has a bug.

## What stands in for the owner

- **Plan approval** is a cold plan review that returns `APPROVE`. Record it in the plan:
  `status: approved` and `approved_by: night (plan review APPROVE, <date>)`.
- **Merge approval** is evidence: a separate walker saw every "Done when" line hold, the gates
  are green at the exact head commit, and the review verdict is `SHIP` for that commit.
- **Decide, do not ask.** An unclear "Done when" line: build the reading that matches the WI's
  Sources, and write the decision in the change request and in `decisions.md`. A question no
  source answers parks the WI, never the run.

## Never

- Ask a person, or wait for one.
- Weaken a gate: no skip, no deleted test, no raised baseline (p-06).
- Merge a WI with a "Done when" line that a walker did not see hold. A WI with no screen walks
  the surface that shows its effect.
- Add a dependency, a module or an ADR that the WI does not name.
- Merge a diff that touches `REVIEW.md`, `gates.conf`, `patterns.conf`, the CI gate step or the
  root guide's Never list. Park it for the owner.
- Run two end-to-end runs at once. Only the merge queue runs them.
- Fix an out-of-scope finding inline. Write a [handoff](../handoff/SKILL.md) and list it.
- Report green that a gate, a test run or a walk did not show (p-09). A worker's report and a
  label are claims. A measurement at the commit is evidence.

## State

All state is in files in the **main checkout**, gitignored: `.agents/night/<date>/queue.md`,
`decisions.md`, `report.md`, and one `wi-<n>.md` per WI, with its captures in `wi-<n>/`. The
orchestrator reads these files, never a worker's prose alone. A fresh orchestrator resumes from
the files.

## 0. Set up, once

1. The owner keeps the machine awake. The run does not change power settings. If the machine
   slept, say so in the report.
2. Resolve the queue with the tracker commands (root `AGENTS.md` § Tracker). Write `queue.md`:
   number, title, state, priority, blockers and their states.
3. **Ready** means: state `Ready`, no open question, every blocker `Done`. Order: priority,
   then the number of WIs it unblocks, then its number.
   Check each ready WI against [product](../../docs/product.md) § Night-ready. A WI that fails
   is parked now, with the failed check as the question. Never build from a vague item: a wrong
   feature costs more than a parked one.
4. Update the main branch. Gate it once in a throwaway worktree with `sh scripts/gates.sh all`.
   Record each gate's exit code in `queue.md` as the **baseline**. A gate that is red here is
   not a WI's to fix.
5. Open `decisions.md` and `report.md` and keep both current. A run that dies at 04:00 must
   leave a true report.

## 1. Launch workers: three at most

For each ready WI:

1. Claim it: `item start <n>` ([item](../item/SKILL.md)). Only `item` writes the state.
2. Start a worker agent in its own worktree, on the branch `night/<n>-<slug>`. Give it: the WI
   number, the path of this file with "follow sections 2 and 3", and the absolute paths of
   `decisions.md` and `wi-<n>.md`. The worker installs dependencies and copies the local
   environment files from the main checkout first.

Hold a WI while another WI in flight plans to touch the same files. Build it from the fresh
main branch after that one merges.

## 2. Worker: plan and review

1. Read the WI and everything it links. The "Done when" lines are the definition of done.
2. Run [plan](../plan/SKILL.md). Where that skill would ask the owner, decide from the Sources
   and log it, or return `PARKED` with the question.
3. The plan's cold review returns `REVISE`: apply and review again, twice at most. A second
   `REVISE` parks the WI. A plan that touches three files or fewer and changes no stored data
   skips the review: set `status: approved`, `approved_by: night (small plan, no review)`, and
   log the skip.
4. On `APPROVE` or a logged skip, write the files the plan touches to `wi-<n>.md`.

## 3. Worker: build, gate, hand over

1. Run [build](../build/SKILL.md). One commit for the WI. A later fix amends that commit.
2. Gate with `sh scripts/gates.sh`. Red that the baseline also shows is environmental: note it.
   Any other red is this WI's.
3. Push the branch. Write `READY-TO-WALK` to `wi-<n>.md` with the commit id and the worktree
   path. Return. **The worker does not walk its own WI.**

The orchestrator then runs [walk](../walk/SKILL.md) with a fresh walker, evidence in
`.agents/night/<date>/wi-<n>/`. The walker gets the WI number, the worktree path and a free
port. It never gets the plan, the diff or the worker's report.

- Every line PASS: write `READY-TO-SHIP` to `wi-<n>.md` with the commit id, the gate exit codes
  and the content of `walk.md`.
- A line FAILs: send `walk.md` to the worker. It fixes and gates again. A **new** walker walks
  again. Two failed walks: `PARKED`.

## 4. Merge queue: one WI at a time

Take `READY-TO-SHIP` WIs in the order they arrive. Before one enters, read its diff and open one
capture yourself.

1. The worker rebases on the main branch and runs `sh scripts/gates.sh all`. This is the only
   place the slow gates run, so one heavy run uses the machine at a time. A rebase with
   conflicts repeats the walk with a new walker. A rebase without conflicts keeps the walk:
   the gates and the review at the new head cover what the main branch added.
2. Run [review](../review/SKILL.md) for the head commit. `BLOCK`: back to section 3 with the
   findings; the queue takes the next WI.
3. `SHIP` and green: open the change request, which closes the WI, and merge it. Linear
   history, one commit.
4. Record the merged commit. `item done <n>`. Read the ready set again from the tracker: a
   merge can unblock WIs. Fill the free slots (section 1).

## 5. Drive it

- **Keep three slots full** while anything is ready. A slot frees when its WI merges or parks.
- **Broadcast corrections.** A defect that one worker hits and others will (a gate that fails on
  load, a port in use, missing seed data) goes to every live worker, with a dated `CORRECTED`
  line in `decisions.md`.
- **Nothing ready and nothing in flight:** run the full end-to-end suite once on the main
  branch, and walk the demo script of the iteration with a fresh walker. A failure becomes a
  handoff. Then the night ends.
- **A usage limit or a crash:** schedule a resume. The files are the state.
- Bounded means scope, never effort: park the WI, keep the run.

## Parking

`item park <n> <question>`: one comment with the question, the options and a recommendation.
Push the branch for the morning. Add a line to the report. Every WI it blocks stays unready.

## Speed budget

Per WI, aim for: the worker's gates under 2 minutes, the walk about 10 minutes, the queue's full
gates under 10 minutes. The run does not run the full end-to-end suite per WI, a second
reviewer, or more than one walker at a time on one product instance. Add a check here only
after a defect escaped that the check would have caught.

## 6. The morning report

Write `.agents/night/<date>/report.md` from
[the report template](../../templates/night-report.md). Post the same text as one comment where
the owner reads first (the queue's tracking item). Decisions for the owner come first. Plain
sentences. A red item at the top beats a green one that is buried.
