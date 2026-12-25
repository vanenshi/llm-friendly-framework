# LLM-Friendly Framework (llmfw)

A way to organize a codebase so that AI agents can plan, build, prove and ship work in it,
with a person asleep. It is Markdown, templates, skills and three POSIX shell scripts. It has
no dependency on a language, a framework, a package manager or a tracker.

The idea in one paragraph: an agent works through file paths and a limited context. A
thousand-line rules file is forgotten by the middle of the task. So put the code for one
product area in one folder, put a short guide next to it, turn every repeated mistake into a
gate, and make a different agent check the result in the running product. Background and
numbers: [Nested AGENTS.md and Modular Monolith](https://vanenshi.com/blog/nested-agents-md-modular-monolith).

## The eight parts

| #   | Part                  | In one line                                                             | Read                                          |
| --- | --------------------- | ----------------------------------------------------------------------- | --------------------------------------------- |
| 1   | Nested guides         | a short `AGENTS.md` next to the code; the root is an index              | [docs/guides.md](docs/guides.md)               |
| 2   | Modules and slices    | one folder per product area, one file per operation, one door           | [docs/modules.md](docs/modules.md)             |
| 3   | Gates                 | one gate list; a rule broken twice becomes a red build                  | [docs/gates.md](docs/gates.md)                 |
| 4   | Design-system gates   | a component owns its look; a call site places it, never restyles it     | [docs/design-system.md](docs/design-system.md) |
| 5   | Skills                | one skill per step of work and per set of repeating files               | [docs/work.md](docs/work.md)                   |
| 6   | Product work          | brainstorm, mockups, and items clear enough to build unattended         | [docs/product.md](docs/product.md)             |
| 7   | Proof                 | tests per operation, then a fresh agent walks the running product       | [docs/proof.md](docs/proof.md)                 |
| 8   | Clean communication   | answer first, plain English, evidence with every "done"                 | [docs/communication.md](docs/communication.md) |

The twelve rules behind them are in [PRINCIPLES.md](PRINCIPLES.md). Which file owns which fact:
[docs/documents.md](docs/documents.md).

## Skills

| Say something like                              | Skill      | It does                                                          |
| ----------------------------------------------- | ---------- | ---------------------------------------------------------------- |
| "what is this repo missing?"                    | `audit`    | a read-only score against the framework                          |
| "adopt the framework here"                      | `adopt`    | six phases, each a small change that ends green                  |
| "add a module / an endpoint for X"              | `module`   | every repeating file, copied from the nearest one                |
| "write the guide for this module"               | `guide`    | Owns, map, Not here, Recipes, Incidents, Gate                    |
| "I have a new idea" / "what should we build?"   | `brainstorm` | a product frame, then a proposal of Work Items                 |
| "here are the meeting notes"                    | `meeting`  | decisions to the knowledge base, the rest to Work Items          |
| "capture this idea" / "what is next?"           | `item`     | the Work Items and their state                                   |
| "is this feature worth building?"               | `shape`    | a product challenge, the flow, a mockup, the size, a verdict     |
| "plan Work Item 12"                             | `plan`     | a plan with proof for each "Done when" line, reviewed cold       |
| "build the plan"                                | `build`    | task by task, tests with the code, gates, one commit             |
| "prove it works"                                | `walk`     | a fresh agent uses the product and checks each "Done when" line  |
| "review before merge"                           | `review`   | a fresh agent returns `SHIP` or `BLOCK` for the exact commit     |
| "work the queue down tonight"                   | `night`    | plan, build, walk, review and merge, unattended, three at a time |
| (during any task, for an out-of-scope finding)  | `handoff`  | one self-contained file for the next session                     |

With the plugin, each is also a command: `/llmfw:night`, `/llmfw:walk`, and so on.

## Install

**Claude Code**, inside a session:

```
/plugin marketplace add vanenshi/llm-friendly-framework
/plugin install llmfw@llm-friendly-framework
```

Then say "audit this repo against llmfw", and after that "adopt the framework here".

**Any other agent**: clone this repository next to yours and tell the agent to follow
`skills/adopt/SKILL.md`. A skill is a plain Markdown procedure; its links are relative.

## What a project looks like after adoption

```
AGENTS.md  CLAUDE.md            the index, and its one-line pointer
REVIEW.md  ARCHITECTURE.md      what the reviewer checks; the current shape
gates.conf  patterns.conf       the only gate list; the forbidden patterns
scripts/gates.sh                the gate runner
scripts/check-repo.sh           keeps the guides honest
scripts/check-patterns.sh       turns a text rule into a red build
<modules>/AGENTS.md             the rules between modules
<modules>/<module>/AGENTS.md    one guide per module, next to its code and tests
docs/adr/  docs/lessons/        decisions; mistakes and the rules they produced
.agents/handoffs/               out-of-scope work, one file each
.agents/plans/  .agents/night/  local, gitignored: plans and night-run state
```

## The scripts

| Script                                                   | Does                                                      |
| -------------------------------------------------------- | --------------------------------------------------------- |
| [`scripts/gates.sh`](scripts/gates.sh)                   | runs `gates.conf`: the merge set, a subset, or all        |
| [`scripts/check-repo.sh`](scripts/check-repo.sh)         | missing guide, missing pointer, long guide, stale path, dead link |
| [`scripts/check-patterns.sh`](scripts/check-patterns.sh) | forbidden text per `patterns.conf`, with a count that only goes down |
| [`hooks/stop-gates.sh`](hooks/stop-gates.sh)             | plugin stop hook: runs the `fast` gates before a turn ends |

They need only the standard POSIX tools (`sh`, `grep`, `sed`) and, when present, `git`. Run their own test with
`sh scripts/test.sh`.

## This repository uses itself

`sh scripts/gates.sh` runs the guide check, the skill check and the script test on this
repository. CI runs the same command.

## Version

`FRAMEWORK_VERSION: 1.1.0`. A project writes the version it adopted in its root `AGENTS.md`.
Changes: [CHANGELOG.md](CHANGELOG.md). Next steps: [ROADMAP.md](ROADMAP.md).
