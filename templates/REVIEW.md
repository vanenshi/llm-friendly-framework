# REVIEW.md

What the reviewer checks before a merge. The reviewer is a fresh agent. It reads the diff from
the main branch to the head commit, and this file as it is on the main branch.

Report only problems that the diff introduces. Open the file and verify each finding first.

## Checks

1. **Module borders.** No import past a module's door. No helper moved to a shared folder for
   one caller. A changed module has its guide updated in the same diff.
2. **One owner per rule.** Authorization, eligibility, pricing and validation each live in one
   place. No branch on a proxy (an id, a kind, a name pattern).
3. **Tests per operation.** Each new or changed operation has a happy path and a denial or
   validation case. Each "Done when" line has a test titled by role and outcome.
4. **Tests are real.** They fail without the change. No skipped test, no assertion on a mock alone.
5. **No weakened gate.** No new suppression, lowered threshold, raised baseline, or removed line
   in `gates.conf`, `patterns.conf` or CI.
6. **Design system.** No restyle at a call site, no raw color, no style hidden in a variable.
7. **Data safety.** A destructive change to stored data carries its marker and its approval.
8. **Secrets.** No secret, no real customer data, no machine-specific path.
9. <A check that is specific to this product.>

## Severity

- **BLOCKER**: data loss or a leak, a removed gate, a secret. Must not merge.
- **MAJOR**: wrong behaviour or a missing test that a user or a later change will hit.
- **MINOR**: naming, structure, clarity. Fix if cheap.
- **NIT**: taste. Never block on it.

## Output format

```
### Findings
- BLOCKER <path>:<line>: <the problem>; <the fix>.
(or: No verified findings.)

### Test quality
One or two lines: do the new tests fail without the change?

### Verdict
SHIP
```

The first line under `### Verdict` is exactly `SHIP` (no BLOCKER and no MAJOR) or `BLOCK`.
