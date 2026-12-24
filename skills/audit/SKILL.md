---
name: audit
description: Score a repository against the llmfw framework without changing it - guides, module borders, gates, design-system gates, proof, flow, communication - and list what is missing, most important first. Use when the user asks to audit, check or score a repo against the framework, asks "what is missing here", or before adopt. Skip when the user wants the changes made (that is adopt) and for a review of one diff (that is review).
---

# Audit: read-only

Change no file. Measure, do not estimate: every verdict has a path or a count as evidence. Say
"not checked" when you did not check.

## Checklist

Answer YES, PARTIAL or NO for each line, with one piece of evidence.

| #  | Check                                                                                         | Source                                         |
| -- | --------------------------------------------------------------------------------------------- | ---------------------------------------------- |
| 1  | The root `AGENTS.md` is an index of 150 lines or fewer; `CLAUDE.md` is one line               | [guides](../../docs/guides.md)                 |
| 2  | A guide above the modules holds the rules between modules                                     | [guides](../../docs/guides.md)                 |
| 3  | Every module has a guide with Owns, Not here, Recipes, Incidents, Gate                        | [guides](../../docs/guides.md)                 |
| 4  | Code is in modules by product area, one file per operation                                    | [modules](../../docs/modules.md)               |
| 5  | A boundary gate fails the build on an import past a module's door                             | [modules](../../docs/modules.md)               |
| 6  | One gate list; people, hooks and CI run the same file                                         | [gates](../../docs/gates.md)                   |
| 7  | A check keeps guides honest: missing guide, missing pointer, stale path                       | [guides](../../docs/guides.md)                 |
| 8  | Design-system gates: no raw color, no palette class, no restyle; each has a test              | [design system](../../docs/design-system.md)   |
| 9  | Every operation has an integration test against real dependencies                             | [proof](../../docs/proof.md)                   |
| 10 | Critical flows run end to end in a gate; test titles name role and outcome                    | [proof](../../docs/proof.md)                   |
| 11 | `## Run and walk` lets a fresh agent start, seed, sign in and drive the product               | [proof](../../docs/proof.md)                   |
| 12 | A `REVIEW.md` and a reviewer that does not share the builder's context                        | [review](../review/SKILL.md)                   |
| 13 | Work Items with "Done when" lines; one writer of the state                                    | [work](../../docs/work.md)                     |
| 14 | Skills for the flow (plan, build, walk, night) and for repeating files (module, guide)        | [work](../../docs/work.md)                     |
| 15 | Handoffs, lessons and ADRs each have one home                                                 | [documents](../../docs/documents.md)           |
| 16 | Reply rules are in the repository's own root guide                                            | [communication](../../docs/communication.md)   |

## How to measure

- Lines and counts: `wc -l AGENTS.md`, the number of `AGENTS.md` files, the number of module folders.
- Run the framework's checks in report mode from the plugin folder, without copying them:
  `sh <plugin>/scripts/check-repo.sh --root . --modules <modules>`.
- Layers or modules: list the top two folder levels of the source. Folders named after layers
  (controllers, services, repositories, components, hooks) mean layers.
- Sample three module guides, never all of them. Name the ones you sampled.

## Output

1. The table: check, verdict, evidence.
2. **Missing**: at most six bullets, most important first. Rank by how many later tasks the gap
   makes slower or wrong.
3. The phase of [adopt](../adopt/SKILL.md) that closes each gap.

For a light audit, use a small model, cap the work at about 15 tool calls, and skip checks 9
and 10 beyond "do the files exist".
