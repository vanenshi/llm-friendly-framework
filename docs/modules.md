# Modules and vertical slices

One deployable application, split into modules by product area. This is a modular monolith. It
is the structure that makes nested guides work: a guide needs a folder to attach to.

## Example first

A request "add a note field to a listing" in a layered codebase touches `controllers/`,
`services/`, `repositories/`, `views/` and `tests/`. A search for "listing" also returns auction
and invoice files. The agent reads a hundred files.

In a modular codebase the same request stays in `modules/listing/`. The agent reads that
folder, its guide and one registry line.

## The shape

```
<modules>/
  AGENTS.md              the rules between modules
  listing/
    AGENTS.md            the module guide
    <door>               the one public entry point
    <api>/               one file per operation (a vertical slice)
    <ui>/                its screens
    <data>               its tables or entities
    <tests>/             its tests
  auction/
  wallet/
```

The names in `<>` are the project's own. The modules guide fixes them once, for every module.

## Rules

1. **One folder per product area.** A module holds its API, its screens, its data and its tests.
   Name it after the product area, never after a technical layer.
2. **One file per operation.** A use case (create a listing, close an auction) is one file or
   one small folder: its input check, its logic, its persistence call. This is the vertical
   slice. A change to one use case opens one file.
3. **One public door.** Other modules import only the door of a module (and the few other files
   the modules guide names, such as its table or its errors). Never an operation file.
4. **Imports go one way.** The modules guide writes the order, for example
   `customer ← order ← invoice ← reports`. A lower module never imports a higher one. A lower
   module that needs something from a higher one declares a port, and the higher one fills it.
5. **A boundary gate fails the build.** Rules 3 and 4 are checked by a machine, with the import
   checker of the project's stack. Without the gate the borders decay in weeks.
6. **Registries are explicit lists.** The few shared files (the router, the schema index, the
   job list, the translations) hold one line per module. No folder scan, no reflection, no
   barrel file: a search for a name finds its registration.
7. **A helper used by one module lives in that module.** A shared folder holds only what three
   or more modules use and what has no product meaning.
8. **A new module is a decision.** Ask the owner first. Then use the
   [module skill](../skills/module/SKILL.md), so every module has the same files.

## What stays outside the modules

- The platform: startup, configuration, the database connection, authentication plumbing.
- The design system: components that own their look. See [design system](design-system.md).
- The registries of rule 6.
- End-to-end tests that walk a flow across modules.

## From layers to modules

Moving a layered codebase takes months. Do it one module at a time, and keep every gate green.

1. Pick the area with the most changes in the last three months.
2. Create its folder and its guide. Move its files; change nothing else.
3. Give it a door. Change every caller to import the door.
4. Turn on the boundary gate for this module only. Record the old violations as a baseline
   that only goes down.
5. Repeat. Each moved module makes the next task in that area cheaper.

Both changes are needed. In the experiment behind the blog post, nested guides on layered code
did not raise how well the agent followed conventions; modules alone raised it one step; both
together raised it two.
