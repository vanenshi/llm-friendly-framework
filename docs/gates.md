# Gates

A gate is a command that exits 0 when a rule holds. Gates replace reminders: an agent follows a
red build more reliably than a paragraph.

## One gate list

`gates.conf` at the root is the only list. One line per gate:

```
# name       | tags          | command
typecheck    | fast,block    | <the project's type check>
lint         | fast          | <the project's linter>
boundaries   | fast          | <the import boundary check>
patterns     | fast          | sh scripts/check-patterns.sh
repo         | fast          | sh scripts/check-repo.sh --modules src/modules
unit         | -             | <unit tests>
integration  | -             | <integration tests>
e2e          | deferred      | <critical end-to-end flows>
```

[`scripts/gates.sh`](../scripts/gates.sh) runs it. The runner is POSIX shell, so it needs no
runtime. The commands are the project's own tools.

| Command                          | Runs                                                 |
| -------------------------------- | ---------------------------------------------------- |
| `sh scripts/gates.sh`            | the merge set: every gate without the `deferred` tag |
| `sh scripts/gates.sh all`        | every gate                                           |
| `sh scripts/gates.sh fast`       | the gates with the name or the tag `fast`            |
| `sh scripts/gates.sh --skip e2e` | every gate but the named ones                        |
| `sh scripts/gates.sh --list`     | nothing; it prints the selection                     |

Tags: `block` ends the run on failure (use it when later gates need this one). `deferred` keeps a
slow gate out of the merge set; it still runs by name, in `all` and in CI. Every other tag is a
subset name you choose.

## Rules

- **Everyone runs the same list.** A person, an agent, the stop hook and CI all call
  `scripts/gates.sh`. CI never keeps its own list of steps.
- **A gate passes only when its command exits 0.** A filtered run (`| grep -v`) is not a pass.
  An earlier green run does not count after the code changed.
- **Never weaken a gate** (p-06). No `--skip` to get to green, no deleted test, no new
  suppression comment, no lowered threshold. A baseline (`max` in `patterns.conf`, a coverage
  threshold) moves in one direction.
- **A CI skip is written down.** If CI skips a slow gate, the root `AGENTS.md` lists the gate,
  the reason and the owner's approval. The gate stays in `gates.conf`.
- **A red gate on a clean main branch is environmental.** Record it once as the baseline; do
  not make a task fix it.

## The ladder: from a sentence to a gate

1. First time a mistake happens: fix it. If it belongs to one module, add a line to that
   module's `## Incidents`.
2. Second time: it becomes a gate. Choose the cheapest one that works:

| The rule is about                    | Gate                                                        |
| ------------------------------------ | ----------------------------------------------------------- |
| text that must not appear            | a stanza in `patterns.conf` (`scripts/check-patterns.sh`)   |
| which file may import which          | the boundary check of the stack                             |
| the shape of the repo and its guides | `scripts/check-repo.sh`, or a project script beside it      |
| code structure                       | a rule in the project's linter                              |
| behaviour                            | a test                                                      |

3. A gate script that has logic has its own test with a red case and a green case
   ([`scripts/test.sh`](../scripts/test.sh) is the example).

## The pattern gate

[`scripts/check-patterns.sh`](../scripts/check-patterns.sh) reads `patterns.conf`. A stanza
names the files, the text that is forbidden there, and the fix:

```
[no-env-outside-config]
files  = ^src/
except = ^src/config/
deny   = process\.env|os\.environ|getenv\(
why    = Read configuration only in src/config.
max    = 0
```

For an existing codebase set `max` to today's count. The gate fails when the count rises, and
also when it falls, until `max` is lowered: the count cannot creep back.

## The stop hook

The plugin's [stop hook](../hooks/stop-gates.sh) runs `sh scripts/gates.sh fast` before the
agent ends a turn. A red gate goes back to the agent while the context is still loaded. Tag as
`fast` only gates that finish in seconds. Tests stay in the merge set.
