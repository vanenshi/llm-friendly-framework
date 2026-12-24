---
name: module
description: Create a new module or a new operation (vertical slice) with every repeating file - the folder, the door, the operation file, its test, the guide, the CLAUDE.md pointer and the registry lines - by copying the nearest existing one. Use when the user asks to add, scaffold or create a module, a slice, an operation, an endpoint or a feature folder. Skip for changes inside an existing operation, and for writing or refreshing a guide alone (that is guide).
---

# Add a module or an operation

Every module has the same files. This skill makes them the same way each time, from the
project's own code, not from a generic template.

## 1. Read

1. `<modules>/AGENTS.md`: the folder layout, the door, the import order, the registries.
2. The guide of the module that is nearest in kind to the new one. Read its Recipes.

## 2a. A new operation in an existing module

1. Follow the module's recipe "Add an operation". If the guide has none, write the recipe
   first from the nearest operation file, then follow it.
2. Create the operation file by copying that nearest file. One file per operation.
3. Add the registry line (the router, the job list).
4. Add the test: a happy path and a denial or validation case, through the real entry point.
   Title it by role and outcome ([proof](../../docs/proof.md)).
5. Run the module's `Gate:` command.

## 2b. A new module

A new module is an **Ask first** action. Confirm the name and the product area with the owner.

1. Create `<modules>/<m>/` with the folders the modules guide lists. Empty folders are not
   created: add a folder with its first file.
2. Create the door. It exports nothing until the first caller needs something.
3. Write `<m>/AGENTS.md` from [the module template](../../templates/AGENTS.module.md) and
   `<m>/CLAUDE.md` with the one line `@AGENTS.md`.
4. Add the module to the table in `<modules>/AGENTS.md` and to the import order.
5. Add the module to the boundary gate's configuration, if the gate lists modules by name.
6. Add one line per registry.
7. Add the first operation with 2a.
8. Run `sh scripts/gates.sh fast`: the `repo` gate proves the guide, the `boundaries` gate
   proves the door.

## Rules

- Copy from the project, never from memory. The nearest file is the convention.
- A helper for this module lives in this module.
- If two operations need the same new rule, one file owns it and the other calls it.
- Say in the reply which files you created and which registry lines you added.
