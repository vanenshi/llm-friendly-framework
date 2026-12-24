# <modules>: the rules between modules

Every product area is one module: one folder, `<m>/`, with its own `AGENTS.md`. Work on one
area stays in its module plus the registries below. Read the module's guide first. Do not read
another module unless that guide names it.

| Path in a module | Holds                                          |
| ---------------- | ---------------------------------------------- |
| `AGENTS.md`      | the module guide                               |
| `<door>`         | the one public entry point                     |
| `<api>/`         | one file per operation                         |
| `<ui>/`          | its screens                                    |
| `<tests>/`       | its tests                                      |

| Module | Product area | Has UI |
| ------ | ------------ | ------ |

Rules between modules (gate `boundaries`):

- Import another module only through its `<door>`. Never an operation file.
- Imports go one way: `<lowest> ← <next> ← <highest>`. A lower module never imports a higher one.
- A helper used by one module lives in that module.

Registries, the only shared files a module change edits, one line per module:
`<router>`, `<schema index>`, `<translations>`.

A new module: ask the owner, then use the `module` skill.

Gate: `sh scripts/gates.sh fast`
