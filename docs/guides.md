# Guides: nested AGENTS.md

A guide is an `AGENTS.md` file that stands next to the code it describes. The agent loads a
nested guide when it reads files in that folder, not at startup. So the instructions an agent
holds match the code it works on, and nothing else.

Background and measurements:
[Nested AGENTS.md and Modular Monolith](https://vanenshi.com/blog/nested-agents-md-modular-monolith).

## Three levels

```
AGENTS.md                      root: the index
<modules>/AGENTS.md            the rules between modules
<modules>/<module>/AGENTS.md   one module guide per module
```

| Level        | Holds                                                                 | Does not hold           |
| ------------ | --------------------------------------------------------------------- | ----------------------- |
| Root         | the map of scopes, the gate commands, the rules that hold everywhere  | how any module works    |
| Modules root | the module table, which module may import which, the registries       | rules of one module     |
| Module       | what it owns, what is not here, recipes, incidents, its gate          | general coding rules    |

Other scopes get a guide the same way when they have rules of their own: the design system, the
test suite, the deploy folder.

## The parts of a module guide

Every module guide has the same parts, in this order. The guide check reads the marked ones.

1. `Owns:` one sentence. The product area, in the words of the product.
2. The map: its URLs or commands, its API, its tables, its one public door.
3. `Not here:` what a reader would expect here but lives elsewhere, with the place.
4. `## Recipes` the steps of the common changes: add an operation, add a field, add a screen.
5. `## Incidents` mistakes made in this module, one line each, with the rule that came out.
6. `Gate:` the one command that checks this module.

If you can keep only one part, keep the recipes. A recipe names real files to copy from.

## Rules

- **The root is an index.** If a rule is true only inside one module, move it to that module's
  guide. Default limits: 150 lines for the root, 80 lines for a nested guide.
- **No general coding rules.** Write where things live in this module and what was decided
  there. Leave out what any good engineer does anyway.
- **Pointers, not copies.** A guide names the file that owns a fact. It does not retell an API
  shape, a field list or a flow.
- **`AGENTS.md` is the source at every scope.** Some tools read `CLAUDE.md`. So each guide has a
  sibling `CLAUDE.md` with one line, `@AGENTS.md`. Edit `AGENTS.md` only.
- **A guide changes in the same commit as the code** that makes it wrong.
- **Document only what the code cannot say soon.** A behaviour belongs in a test title, a
  decision in an ADR.

## Keep guides honest

[`scripts/check-repo.sh`](../scripts/check-repo.sh) fails the build when:

- a module folder has no guide, or a guide lacks one of its parts;
- a guide has no `CLAUDE.md` pointer, or the pointer holds more than the one line;
- a guide is longer than its limit;
- a path in backticks inside a guide does not exist;
- a relative link in a Markdown file does not resolve.

It cannot catch a guide that is wrong. The [review](../skills/review/SKILL.md) checks that a
change to a module updates its guide.

## When one flat file is enough

If the whole codebase fits in the agent's context and the instruction file is one page, use one
`AGENTS.md`. Nested guides pay off when a task would otherwise load rules of other areas. The
gain is smaller for a task that crosses several modules, because each one loads its guide.

Verified loading behaviour: Claude Code. Other agents read the nearest `AGENTS.md` by their own
rules; the structure costs nothing where a tool loads only the root.
