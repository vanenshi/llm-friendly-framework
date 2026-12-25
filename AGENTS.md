# llmfw: agent contract

The LLM-Friendly Framework: Markdown documents, templates, skills and three POSIX shell scripts.
It has no language runtime and no package manager. Keep it that way.

`AGENTS.md` is the source. `CLAUDE.md` is one line, `@AGENTS.md`.

## Map: need → file

| Need                                   | Read                         |
| -------------------------------------- | ---------------------------- |
| The twelve rules and their IDs         | `PRINCIPLES.md`              |
| One topic in depth                     | `docs/` (one file per topic) |
| A procedure an agent follows           | `skills/<name>/SKILL.md`     |
| A file a project copies                | `templates/`                 |
| The gate runner and the checks         | `scripts/`                   |
| The plugin manifest and the stop hook  | `.claude-plugin/`, `hooks/`  |

## Gates

```
sh scripts/gates.sh
```

`gates.conf` is the only gate list. CI runs the same command.

## Always

- One home per fact: a topic lives in one file under `docs/`; a skill points at it.
- A skill description has a trigger ("Use when") and a skip clause ("Skip").
- A script with logic has a red case and a green case in `scripts/test.sh`.
- Write in plain English: `docs/communication.md`.
- A change that users see gets a line in `CHANGELOG.md`.

## Ask first

- A new skill, a new principle, a new script.
- A change to the format of `gates.conf` or `patterns.conf`: projects depend on it.

## Never

- Add a dependency on a language, a framework, a package manager or one tracker.
- Name one stack's tool as a requirement. A tool name is an example, and the text says so.
- Renumber or reuse a principle ID.

`FRAMEWORK_VERSION: 1.1.0`
