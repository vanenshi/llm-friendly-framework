# <Product>: agent contract

<One or two sentences: what the product is, for whom, and its one deployable shape.>

`AGENTS.md` is the source at every scope. Each `CLAUDE.md` is one line, `@AGENTS.md`. Edit
`AGENTS.md` only. This file is an index: it explains no module.

## Map: need → file

| Need                                        | Read                                   |
| ------------------------------------------- | -------------------------------------- |
| Which module owns a product area            | `<modules>/AGENTS.md`, then its guide  |
| What exists and how the parts fit           | `ARCHITECTURE.md`                      |
| Brand, tokens, components and variants      | `<design-system>/AGENTS.md`            |
| What a reviewer checks                      | `REVIEW.md`                            |
| Major architecture decisions                | `docs/adr/`                            |
| What the product does now                   | test titles                            |
| What is not built yet, the state of work    | the tracker (§ Tracker)                |

## Gates

```
sh scripts/gates.sh          # the merge set
sh scripts/gates.sh fast     # seconds; the stop hook runs this
sh scripts/gates.sh all      # every gate, deferred ones too
```

`gates.conf` is the only gate list. A gate passes only when its command exits 0.

CI skips (gate, reason, owner approval): none.

## Run and walk

| Line     | Value                                                    |
| -------- | -------------------------------------------------------- |
| Start    | `<one command>`; the port comes from `<PORT variable>`   |
| Seed     | `<command>`; accounts: `<role: sign-in name>`            |
| Sign in  | <the steps, through the product's own screens>           |
| Surface  | <browser / simulator / terminal / HTTP client>           |
| Evidence | `.agents/night/<date>/wi-<n>/` or `.agents/walks/wi-<n>/` |

## Tracker

<Hosted issues or files in `work/`. The commands to list, read, create, set the state of, and
comment on a Work Item. The `item` skill is the only writer of the state.>

## Always

- Read the guide of a module before you change code in it.
- <A rule that holds in every module, as one checkable line.>
- Out-of-scope bug or debt found during a task: write a handoff. Do not fix it inline.

## Ask first

- A new module, a new dependency, a new ADR.
- <An action that is hard to undo here.>

## Never

- Weaken a gate: no skip, no deleted test, no new suppression, no raised baseline.
- Restyle a design-system component at a call site. Add a variant.
- <A destructive action of this project.>

## Replies

Answer first: one bold sentence of 20 words or fewer. Then the evidence, then a **Summary** of
the decisions the reader must make. Short sentences, one term for one thing, exact identifiers.
"Done" comes with evidence: the gate summary, the test names, the path of the walk.

## Versions that differ from training data

| Tool | Version here | What changed |
| ---- | ------------ | ------------ |

`FRAMEWORK_VERSION: 1.1.0`
