# Architecture

The current shape. A decision and its reasons live in an ADR; this file says what exists now.

## One request, end to end

<Trace one real request: entry → the module's door → the operation file → persistence → side
effects. Name real paths.>

## Cross-cutting parts

| Part                 | Where       | The one rule                 |
| -------------------- | ----------- | ---------------------------- |
| Authentication       | `<path>`    | <...>                        |
| Tenancy or ownership | `<path>`    | <...>                        |
| Configuration        | `<path>`    | read only here               |
| Background work      | `<path>`    | <...>                        |

## Modules

See `<modules>/AGENTS.md` for the module table and the import order.
