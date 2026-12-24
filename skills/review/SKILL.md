---
name: review
description: Review a finished change before merge with a fresh reviewer agent that reads only the diff, the Work Item and REVIEW.md as it is on the main branch, verifies each finding in the file, and returns SHIP or BLOCK for the exact head commit. Use when the user asks for a pre-merge review or a verdict on a branch, after a walk passes, and before any merge. Skip for reviewing a plan (plan does its own cold review), for proving behaviour (that is walk), and for an audit of the whole repository (that is audit).
---

# Review before merge

Review once, at the end. The reviewer is a fresh agent: it does not share the builder's context,
so it catches what the builder's context hides (p-08).

## The caller

1. The gates are green at the head commit. The walk passed at the head commit, or at the
   commit that a rebase without conflicts carried to the head.
2. Start a fresh reviewer agent with read-only tools. Give it:
   - the diff from the main branch to the head, and the head commit id;
   - the text of the Work Item;
   - `REVIEW.md` **as it is on the main branch**, never the branch's copy;
   - the guide of each module the diff touches.
   Never give it the plan or your reasoning.
3. Verify each finding yourself before you act on it. A finding you cannot reproduce: say so.
4. Fix every BLOCKER and MAJOR. Then run the gates again and review again with a new reviewer.
5. Record the verdict with the head commit id. A verdict for an older commit is not a verdict.

## The reviewer

Checks come from the project's `REVIEW.md`. If the project has none, use
[the template](../../templates/REVIEW.md). In every project also check:

- **Module borders.** No import past a door. A changed module has its guide updated.
- **Proof.** Every "Done when" line has a test titled by role and outcome. The tests fail
  without the change.
- **Gates.** No weakened gate, no new suppression, no raised baseline. A diff that changes
  `REVIEW.md`, `gates.conf`, `patterns.conf` or the CI gate step is a BLOCKER for an agent
  merge: the owner lands it.
- **Design system.** No restyle at a call site; no style hidden in a variable.
- **One owner.** No rule re-derived, no branch on a proxy.

Rules for the reviewer:

- Report only problems the diff introduces. Open the file and verify before you report.
- Each finding is one line: severity, `path:line`, the problem, the fix.
- End with `### Verdict` and exactly `SHIP` (no BLOCKER, no MAJOR) or `BLOCK`.
- Never edit a file.

## Merge

Merge only on `SHIP` for the exact head commit, with green gates at that commit. Keep the
history linear: rebase, then fast-forward. One commit per Work Item.
