# Flow of work

How a request becomes shipped code. The tracker holds the work. The repository holds the code
and the rules. The tests hold the truth about what the product does.

Before an item is `Ready`, the product work happens with a person: [product](product.md) holds
the brainstorm, the mockups, the iterations and the definition of a night-ready item.

```
idea ─► item add ─► Backlog ─► shape (features only) ─► item ready ─► Ready
                                                                        │
     Done ◄─ merge ◄─ In review ◄─ walk ◄─ build ◄─ plan ◄─ item start ◄┘
```

| Step    | Skill                                       | Writes                                  |
| ------- | ------------------------------------------- | --------------------------------------- |
| Explore | [`brainstorm`](../skills/brainstorm/SKILL.md) | a brief and a proposal of Work Items  |
| Meeting | [`meeting`](../skills/meeting/SKILL.md)     | decisions, and Work Items for the rest  |
| Capture | [`item`](../skills/item/SKILL.md)           | a Work Item in `Backlog`                |
| Shape   | [`shape`](../skills/shape/SKILL.md)         | the `## Shape` section of the Work Item |
| Plan    | [`plan`](../skills/plan/SKILL.md)           | a local plan file, cold-reviewed        |
| Build   | [`build`](../skills/build/SKILL.md)         | code, tests, one commit                 |
| Prove   | [`walk`](../skills/walk/SKILL.md)           | `walk.md` and its evidence              |
| Review  | [`review`](../skills/review/SKILL.md)       | a verdict for the exact commit          |
| Night   | [`night`](../skills/night/SKILL.md)         | many Work Items, unattended             |
| Aside   | [`handoff`](../skills/handoff/SKILL.md)     | a handoff file for out-of-scope work    |

## The Work Item

A Work Item (WI) is the whole brief. A teammate or an agent who takes a `Ready` WI needs nothing
else. Template: [`templates/work-item.md`](../templates/work-item.md).

| Section        | Holds                                                                    |
| -------------- | ------------------------------------------------------------------------ |
| `## Problem`   | who has the problem and what it costs them, in their words               |
| `## Done when` | checkable lines, each "<role> <does> and <sees or gets>"; the `Walk as:` line |
| `## Out of scope` | the neighbour features the agent must not build                       |
| `## Shape`     | features only: the flow, the screens, the size, written by `shape`       |
| `## Sources`   | who asked, the links                                                     |

The "Done when" lines are the definition of done. The plan covers each one. Each one becomes a
test titled by role and outcome. The walker checks each one in the running product.

## States

| State         | Meaning                                  |
| ------------- | ---------------------------------------- |
| `Backlog`     | captured, not ready to build             |
| `Ready`       | approved as product, can be built        |
| `In progress` | someone is building it (a claim)         |
| `In review`   | a change request is open                 |
| `Parked`      | stopped on a question; a comment asks it |
| `Done`        | merged                                   |
| `Closed`      | not planned: a kill or defer verdict     |

Types: `feature`, `bug`, `task`, `debt`. Only a feature is shaped.

## Rules

- **Capture costs one line.** An idea goes to `Backlog` with who asked. Capture never starts
  shaping or planning.
- **A feature is shaped before it is built.** `shape` challenges it (who, how often, what
  breaks without it, the smallest version) and ends with `build`, `shrink`, `defer` or `kill`.
- **Kill and defer are closed items with the reason** (`item close`). A dead idea needs a new
  fact to come back.
- **The state has one writer** (p-11): the `item` skill. No other skill, hook or person edits it.
- **A question the WI does not answer parks the WI.** It goes back as one comment with the
  question, the options and a recommendation. Never into a side document.
- **No backlog, roadmap or requirement prose in the repository.** The tracker holds what is
  not built. Test titles hold what is built.
- **Plans are local.** A plan file is gitignored and belongs to the person or agent building.

## The tracker

The framework names no tracker. The root `AGENTS.md` has a `## Tracker` section that says, for
this project, how to list, read, create, change the state of, and comment on a WI.

| Tracker          | State lives in            | Typical commands           |
| ---------------- | ------------------------- | -------------------------- |
| Hosted issues    | a status field or a label | the host's command line    |
| Files (no host)  | `status:` in `work/<n>-<slug>.md` | an editor and `git` |

The file tracker is the default for a new project with no host: one Markdown file per WI from
the template, numbered in order. It moves to a hosted tracker later without a change to any skill.
