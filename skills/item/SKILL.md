---
name: item
description: Arrange the Work Items in the project's tracker - show status, capture an idea in one line, mark ready, claim, park with a question, set priority, link a blocker, close. It is the only writer of the state of work. Use when the user asks to add, capture, list, start, park, prioritize or close work, or asks what to do next. Skip for challenging a feature (that is shape), for planning how to build one (that is plan), and for out-of-scope findings during a task (that is handoff).
argument-hint: "[status | add <idea> | ready <n> | start <n> | review <n> | park <n> <question> | priority <n> <1|2|3> | block <n> by <m> | iteration <n> <title> | done <n> | close <n> <kill|defer> <reason>]"
---

# Arrange the Work Items

The flow and the states: [work](../../docs/work.md). The commands for this project's tracker
are in the root `AGENTS.md` § Tracker. If that section is missing, use the file tracker:
`work/<n>-<slug>.md` from [the template](../../templates/work-item.md), state in `status:`.

**This skill is the only writer of the state** (p-11). A state change is one write, then one
read that confirms it.

| Command                | Does                                                                              |
| ---------------------- | --------------------------------------------------------------------------------- |
| `status` (default)     | list by state: In progress, In review, Parked, Ready (by priority), Backlog count |
| `add <idea>`           | create a WI in `Backlog` with who asked in `## Sources`. One line is enough       |
| `ready <n>`            | check the WI (below), then set `Ready`                                            |
| `start <n>`            | set `In progress` and name the claimant. Refuse if it is not `Ready`              |
| `review <n>`           | set `In review` when the change request is open                                   |
| `park <n> <question>`  | set `Parked`; leave one comment: the question, the options, a recommendation      |
| `priority <n> <1-3>`   | set the priority                                                                  |
| `block <n> by <m>`     | record that WI n waits on WI m                                                    |
| `iteration <n> <title>`| put the WI in an iteration; a new iteration needs its demo script first           |
| `done <n>`             | confirm the change is merged, then set `Done`                                     |
| `close <n> <verdict>`  | set `Closed` with the verdict (`kill` or `defer`) and the reason as one comment   |

## The check before `ready`

Run the ten checks of [product](../../docs/product.md) § Night-ready. Say which check fails,
and stop; never set `Ready` on a partial pass. The test behind the list: could a walker with
only this item say PASS or FAIL for each "Done when" line?

A `feature` with no `## Shape` section: offer [shape](../shape/SKILL.md). The owner may skip it
with a recorded reason.

## Rules

- `add` never starts shaping or planning. It captures and stops.
- An item states a problem. Restate an idea shaped like a solution as the problem it solves.
- An item is end to end: what the user sees and what the server enforces. Never split one
  problem into an API item and a screen item.
- No secret, credential or real customer data in an item.
- Search closed items before `add`. A match with a kill or defer verdict: quote the reason.
- Never edit the body of a WI to change its meaning; that is the owner's or `shape`'s.
- After any change, print the one line that changed.
