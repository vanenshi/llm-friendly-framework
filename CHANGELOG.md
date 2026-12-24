# Changelog

## 1.1.0

Product work, so that an item is clear enough for the night run.

- `docs/product.md`: the night-ready definition of a Work Item (ten checks), the mockup rules,
  the evidence rule, iterations with a demo script, meetings.
- New skill `brainstorm`: frame a whole new idea, walk the product as it is, propose items.
- New skill `meeting`: decisions to `docs/knowledge/`, everything else to Work Items.
- `shape` draws a mockup with every state and writes a fixed `## Shape` section. It names the
  Intent plugin's skills as an optional tool for each design step.
- `item ready` and `night` run the night-ready check; `night` parks an item that fails it.
- `item iteration`; the Work Item template gains `Walk as:`, `## Out of scope` and `iteration`.
- `walk` compares a screen with its mockup; `night` walks the demo script of the iteration.
- New template `templates/brief.md`.

## 1.0.0

A full rewrite. Nothing from 0.2.0 carries over unchanged.

- **No language or framework dependency.** Node, npm, the Oxlint plugin, dependency-cruiser
  config and the per-stack recipes are gone. The framework is Markdown plus three POSIX shell
  scripts.
- **Nested guides** follow the three levels of the blog post: a root index, a guide for the
  rules between modules, and one guide per module with fixed parts (Owns, map, Not here,
  Recipes, Incidents, Gate). `scripts/check-repo.sh` keeps them honest.
- **One gate list.** `gates.conf` and `scripts/gates.sh` replace `check-repo.mjs` and
  `llmfw.config.json`. `scripts/check-patterns.sh` and `patterns.conf` turn a text rule into a
  gate, with a baseline that only goes down.
- **Design-system gates**: a component owns its look, and a call site never restyles it.
- **Workflow skills**: `audit`, `adopt`, `module`, `guide`, `item`, `shape`, `plan`, `build`,
  `walk`, `review`, `night`, `handoff`. The old skills that loaded one rule file each are gone.
- **Proof**: every "Done when" line gets a test and a walk by a separate agent.
- **Night worker**: the `night` skill works a queue of Ready Work Items down unattended.
- **Clean communication**: reply rules, in `docs/communication.md` and the root guide template.
- The hook is now a `Stop` hook that runs the `fast` gates. The `PreToolUse` hook that blocked
  edits to generated output is gone; use a `patterns.conf` stanza or a file permission instead.
- Principle IDs are new: `p-01` to `p-12`. The `con-NN` and the rule-file IDs (`llm-`, `vs-`,
  `err-`, `tst-`, `vc-`, `doc-`) are retired. A project that cites them keeps its own copy.
- `prompts/`, `adoption/`, `conventions/`, `agents/`, `gates/` and `workflow/` are removed;
  their content is in `docs/`, `templates/` and `skills/`.


## 0.2.0

- Packaged as a Claude Code plugin (`llmfw`): `.claude-plugin/plugin.json` + `marketplace.json`,
  skills `llmfw:audit`, `llmfw:adopt`, `llmfw:bootstrap` wrapping `prompts/*.md`.
- Split conventions into on-demand skills (`llmfw:principles` + one per `conventions/*.md` file) so
  rule files load per task instead of always-on; `conventions/README.md` and
  `agents/templates/AGENTS.root.md` document the split.
- Added a discovery phase (`adoption/discover.md`, skill `llmfw:discover`) that mines an existing
  repo's own conventions before `existing-project.md` Phase 0 writes any docs.
- Self-CI: pinned `oxlint@1.83` in the fixtures runner, added root `package.json` and
  `llmfw.config.json` so the framework runs its own gates, `check-repo.mjs` now exits 1 (not 2) on
  a missing config unless `--allow-missing-config` is passed, and a GitHub Actions workflow runs
  both gates on push/PR.
- Added the first hook-layer gate: `hooks/block-generated-edit.mjs` (`PreToolUse` on
  `Edit|Write|MultiEdit`) blocks edits under configured `generatedPaths` before they happen
  (`llm-08`), documented as gate-ladder Layer 0.
- Fixed a broken table row in `agents/templates/AGENTS.root.md` (`<backend | frontend>` →
  `<backend or frontend>`).

## 0.1.0

- Initial framework: `PRINCIPLES.md`, `conventions/`, `agents/`, `gates/` (`check-repo.mjs` +
  TypeScript Oxlint stack), `adoption/`, `workflow/`, `prompts/`.
