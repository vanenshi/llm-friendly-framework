---
name: walk
description: Prove a change by using the running product as a person would - a fresh walker agent starts the product, signs in with seed data, checks every "Done when" line of the Work Item through the real surface (browser, simulator, terminal or a client call), captures evidence and returns PASS or FAIL per line. Use when the user asks to walk, test manually, verify in the browser, or prove a change works, and after every build before the review. Skip for running the automated gates (run the gate list), for reviewing a diff (that is review), and for a change with no observable behaviour.
argument-hint: "<Work Item number> [where the product runs]"
---

# Walk a Work Item

Rules of a walk: [proof](../../docs/proof.md) § The walk. Two roles. They are never the same
agent (p-08).

## The caller

1. Check that the gates are green at the head commit. A walk on a red build proves nothing.
2. Start a **fresh** agent as the walker. A small model is enough. Give it only:
   - the Work Item number, or the text of its "Done when" lines;
   - where the code is (the worktree path) and a free port;
   - the root `AGENTS.md` § Run and walk;
   - the evidence folder, `.agents/walks/wi-<n>/`.
   Never give it the plan, the diff or your report.
3. Read `walk.md` and open at least one capture yourself.
4. All lines PASS: go on to [review](../review/SKILL.md). A line FAILs: fix, run the gates
   again, and start a **new** walker. Two failed walks: stop and report to the owner.

## The walker

1. Read the "Done when" lines. They are the test plan.
2. Start the product with the Start line of § Run and walk, on the given port. Send its output
   to `server.log` in the evidence folder.
3. Seed, then sign in through the product's own screens with a seed account.
4. For each line:
   1. Do what the role in the line does: click, type, read, wait. No API call or script stands
      in for a click.
   2. Capture the result: a screenshot, a terminal transcript or a response body.
   3. **Read the capture back** against the line. It passes only if it shows the value that
      only this change produces.
   4. Read `server.log` since the last line. An error or a stack trace fails the line.
5. If the WI links a mockup, compare the screen with it: the same parts, the same copy, the
   same states. A difference fails the line, with both captures.
6. Walk the states around each line: empty, denied (a role without the permission), a reload,
   the second language or layout direction if the product has one.
7. For a `bug` WI: first reproduce the bug on the main branch and capture it.
8. Write `walk.md`:

   ```
   | Done when | Verdict | Capture | What it shows |
   ```

9. Stop the product. Close what you opened. Return the path of `walk.md` and the count of FAILs.

## Verdict rules

- **The default is FAIL.** "The page rendered" is not a pass.
- A login wall, a blank page, an error page, or a screen that a broken build also shows is a
  capture failure: FAIL, with the reason.
- If you cannot start the product or sign in, every line is FAIL, and the report says which
  line of § Run and walk is wrong. That is a finding about the project, not about the change.
- Never fix the code. A walker observes.
