---
name: guide
description: Write, refresh or shrink an AGENTS.md guide - a module guide with its parts (Owns, map, Not here, Recipes, Incidents, Gate), the rules-between-modules guide, or the root index - from the code as it is. Use when the user asks to write or update a guide, AGENTS.md, CLAUDE.md or module card, when a root file grew too long, when the guide check fails, or after an incident that a guide should record. Skip for creating the module itself (that is module) and for documents that are not guides (see the document map).
---

# Write a guide

Rules for guides: [guides](../../docs/guides.md). A guide says where things live here and what
was decided here. It holds no general coding rules (p-03).

## A module guide

1. Read the module: its folder tree, its door, its registry lines, its tests' titles. Read the
   last 20 commits that touched it: `git log --oneline -20 -- <module>`.
2. Write from [the template](../../templates/AGENTS.module.md), in this order:
   - `Owns:` one sentence, in the words of the product.
   - The map: URLs or commands, API, data, door. Names only; no shapes, no field lists.
   - `Not here:` each thing a reader would look for here, with the place that owns it.
   - `## Recipes`: one per common change. Find the common changes in the commit log. Each step
     names a real file to copy or edit. Three recipes are enough to start.
   - `## Incidents`: one line per past mistake, with the rule and the gate or test that holds it.
     Find them in reverted commits, fix commits and `docs/lessons/`.
   - `Gate:` the one command.
3. Write `CLAUDE.md` beside it: `@AGENTS.md`.
4. Test the guide: give a fresh small-model agent one of the recipes as a task, with the guide
   only. If it reads files outside the module, the guide lacks a pointer. Fix the guide.
5. Run `sh scripts/check-repo.sh --modules <modules>`.

## Shrink the root

1. For each rule in the root ask: "Is this true in every module?" If no, move it to the guide of
   the scope where it is true. Move it; leave no copy.
2. Replace an explanation with a row in the map that points at its owner.
3. Stop at 150 lines or fewer.

## After an incident

1. Add one line to `## Incidents` of the module where it happened.
2. If the same mistake happened before, it becomes a gate ([gates](../../docs/gates.md) § The
   ladder). Name the gate in the line.

## Rules

- Write the guide in the same change as the code that makes it wrong.
- A fact that another file owns gets a pointer, not a copy (p-04).
- Cut a line if deleting it would not cause a mistake.
