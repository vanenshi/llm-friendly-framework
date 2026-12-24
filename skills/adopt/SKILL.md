---
name: adopt
description: Bring the llmfw framework into a repository, new or existing, in phases that each end green - one gate list, a root guide, module borders, nested module guides, design-system gates, proof by walking. Use when the user asks to adopt, set up, bootstrap or install the framework in a repo, or to move a layered codebase to modules with guides. Skip for a read-only score (that is audit), for one new module in a repo that already uses the framework (that is module), and for writing one guide (that is guide).
---

# Adopt the framework

Read [PRINCIPLES.md](../../PRINCIPLES.md) first. Each phase is one change request that ends with
green gates. Never a big-bang rewrite. Ask the owner before each phase starts; report after each.

For a new repository do phases 1 to 3 on day one, and create modules from the first feature.
For an existing one, run [audit](../audit/SKILL.md) first and use its scorecard as the input.

## Phase 1: one gate list, one start command

1. Copy [`scripts/gates.sh`](../../scripts/gates.sh),
   [`check-repo.sh`](../../scripts/check-repo.sh) and
   [`check-patterns.sh`](../../scripts/check-patterns.sh) into the repository's `scripts/`.
2. Write `gates.conf` from [the template](../../templates/gates.conf). Each line calls a tool
   the project already has. Do not add a tool in this phase. Leave out the `repo`, `patterns`
   and `boundaries` lines; later phases add them.
3. Run `sh scripts/gates.sh all`. A gate that is red today gets the `deferred` tag and a
   [handoff](../handoff/SKILL.md) that names the failure. Do not fix it in this phase.
4. Point CI at `sh scripts/gates.sh`. Delete the step list that CI kept on its own.
5. Make the product start with one command on a clean checkout, with seed data.

Done when: `sh scripts/gates.sh` exits 0 locally and in CI, and the start command works.

## Phase 2: the root guide

1. Write the root `AGENTS.md` from [the template](../../templates/AGENTS.root.md): the map,
   the gates, `## Run and walk`, `## Tracker`, Always / Ask first / Never, `## Replies`.
2. Move every rule that holds in one area out of the root, into a note for phase 4.
3. Add `CLAUDE.md` with the one line `@AGENTS.md`. Add `REVIEW.md` from its template.
   Create each folder the map names (`docs/adr/` with a `README.md`), so no pointer is stale.
4. Add the `repo` gate: `sh scripts/check-repo.sh`.

Done when: the root is 150 lines or fewer, and the `repo` gate is green.

## Phase 3: borders

Follow [modules](../../docs/modules.md) § From layers to modules.

1. List the product areas with the owner. Name each after the product, not a layer.
2. Write `<modules>/AGENTS.md` from [its template](../../templates/AGENTS.modules.md): the
   module table, the door, the import order, the registries.
3. Move one area: the one with the most changes in the last three months. Move files only.
4. Add the `boundaries` gate with the import checker of the stack. Record old violations as a
   baseline that only goes down.

Done when: one module exists behind a door, and a cross-module import fails the build.

## Phase 4: module guides

1. For each module run [guide](../guide/SKILL.md). Recipes first.
2. Add `--modules <modules>` to the `repo` gate, so a module without a guide fails the build.

Done when: every module has a guide with its parts, and the `repo` gate is green.

## Phase 5: design-system gates

Follow [design system](../../docs/design-system.md). Skip for a product with no screens.

1. Write `patterns.conf` from [the template](../../templates/patterns.conf), with `max` set to
   today's counts. Add the `patterns` gate.
2. Add the `no-restyle` rule in the project's linter, with a red and a green test file.
3. Write the design system's own guide: the tokens, the components, the recipe "add a variant".

Done when: a raw color and a restyled component each fail the build.

## Phase 6: proof and flow

1. Tag the critical end-to-end flows and add the `e2e` gate ([proof](../../docs/proof.md)).
2. Run one [walk](../walk/SKILL.md) on a recent change, to prove `## Run and walk` is complete.
3. Choose the tracker and fill `## Tracker` ([work](../../docs/work.md)).
4. Create `docs/lessons/` and `.agents/handoffs/`; gitignore `.agents/plans/`,
   `.agents/night/` and `.agents/walks/`.

Done when: a fresh agent took one Work Item from `Ready` to merged with the skills alone.

## Remaining modules

Move one module per change request (phase 3 step 3, then phase 4). Lower each baseline as you go.

## Rules

- Never weaken a gate to finish a phase (p-06). A red gate that you cannot fix is a finding.
- Write the adopted version in the root `AGENTS.md`: `FRAMEWORK_VERSION: <version>`.
- A finding outside the phase becomes a [handoff](../handoff/SKILL.md).
