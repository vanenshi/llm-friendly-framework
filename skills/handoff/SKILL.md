---
name: handoff
description: Write one self-contained handoff file for out-of-scope work found during a task - a bug, a debt, a deliberate shortcut, a failed manual check - so a fresh session can act on it without this conversation. Use when a finding is outside the current task, when a shortcut is taken on purpose, when a walk or a review finds something that is not this change's to fix, and instead of offering "should I also fix…". Skip when the finding is in scope (fix it), when it is a product idea (that is item add), and for the report of a night run.
---

# Write a handoff

Out-of-scope work goes on paper, not into the diff and not into the chat (p-10).

1. Decide: is it in scope? A line you already edit, or a cause of the current failure: fix it.
   Anything else: hand it off.
2. Write `.agents/handoffs/<date>-<slug>.md` from [the template](../../templates/handoff.md).
   - **Context**: the task that surfaced it, in one or two lines.
   - **Problem**: evidence as `path:line`, error text verbatim, the failing command and output.
   - **Contract**: the expected behaviour or the shape of the fix.
   - **Acceptance**: commands with checkable output. Never "works correctly".
3. Test it: would a fresh session with only this file know what to do? If not, add the pointer
   that is missing.
4. A deliberate shortcut also gets a comment at the code: what was cut, the ceiling, the
   handoff path.
5. Name every handoff you wrote in your final reply.

## Life of a handoff

- `plan <handoff path>` turns it into a plan; `item add` turns it into a Work Item when it needs
  a product decision.
- Delete the file in the change that lands the work, or when the owner refuses it.
- Handoffs are committed. A handoff in a worktree is committed on that worktree's branch.
