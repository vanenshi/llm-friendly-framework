# Clean communication

An agent writes more text than a person can read. These rules make the answer easy to find and
easy to read. They hold for a reply in chat, a plan, a handoff, a report and a change request.

## Example first

```
**The test fails because the token expires after 1 s on CI.**

- ❌ Cause: `auth.spec.ts:42` sets `ttl: 1000`. CI is slower than 1 s.
- ✅ Fix: I set `ttl: 60_000`. The test passes 20 of 20 runs.
- ⚠️ Two other specs use `ttl: 1000`. They can fail the same way.

**Summary**
- 👉 Decide if I fix the two other specs now (~10 min).
- Waiting on you.
```

## The shape of a final reply

1. **One bold sentence, 20 words or fewer**: the answer, the result, or the decision needed.
2. Evidence, then open items.
3. **Summary**: every decision the reader must make, the follow-ups, what went wrong, and
   whether the work is finished or waits on the reader. Do not repeat the first sentence.

Skip the shape for a one-line answer, a confirmation, a command or code alone. Text between
steps of work is one short line at most, with no preamble.

## Plain English

- An instruction has 20 words or fewer. A description has 25 or fewer. One instruction per sentence.
- Condition first: "If the build fails, read the log."
- Active voice. Instructions in the imperative. Simple tenses: "I fixed it."
- One term for one thing, every time. Plain verbs: "use", "start", "find".
- Keep the articles. No telegraph style.
- Identifiers, error text, commands, `file:line` and numbers stay exact.
- Never cite a bare ID. Add three to five words that say what it is.

## Layout

- A paragraph has 3 lines or fewer. One idea per bullet. Two levels of nesting at most.
- A table for 2 or more options, or 3 or more attributes.
- Steps are numbered, one action each, with the expected result: "Run `X`. You see `Y`."
- Give a time estimate in real units: "~15 min".
- Example first, rule second: trace one real case with real paths, then generalize.
- An error report states the cause and the fix.
- One next action beats a menu. One tangent at most, as a separate question at the end.

## Marks

Marks show what needs the reader's eyes. One per line at most, at the start of the line. Never
as decoration.

| Mark | Meaning                                |
| ---- | -------------------------------------- |
| 👉   | the reader must do or decide something |
| ⚠️   | a risk to know about; no action        |
| ❌   | fails or broken                        |
| ✅   | works or done                          |
| ⏳   | still running                          |

A risk that needs a decision is a 👉, and it goes in the Summary.

## Honest reports

- Report what happened. If a test fails, show the output. If a step was skipped, say so.
- "Done" comes with evidence (p-09): the gate summary, the test names, the path of the walk.
- A question is not a build order. Answer it, or file a Work Item. Build only when asked.
- Ask one decision at a time, with your recommendation first.
- If the reader is wrong, or a better design exists, say so first. Then do what they decide.

## Where the rules live in a project

The root `AGENTS.md` carries a short `## Replies` section that points here, so every session
loads it. A project that wants another style edits that section; it is the owner of the rule.
