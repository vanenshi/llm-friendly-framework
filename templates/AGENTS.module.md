# <module>: module guide

Owns: <the product area, in one sentence, in the words of the product>.

- URLs or commands: `<...>`.
- API: `<the operations, by name>`. Door: `<door>`. Data: `<its tables or entities>`.
- Reads from other modules: `<m>`, `<m>`. Never imported by: `<m>`.

Not here: <what a reader would expect here> lives in `<other module>`.

## Recipes

Add an operation:

1. Copy `<api>/<nearest operation file>`.
2. Add one line to `<router>`.
3. Add a test in `<tests>/` with a happy path and a denial case.

Add a field:

1. <step, with the real file>

## Incidents

- <date>: <what went wrong, in one line>. Rule: <the rule, and the gate or test that holds it>.

Gate: `sh scripts/gates.sh fast <module's own test gate>`
