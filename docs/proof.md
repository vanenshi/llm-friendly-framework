# Proof: how an agent tests its own work

"The gates are green" proves that the code is consistent. It does not prove that the feature
works. An agent proves its work on four levels, and the last one is done by a different agent.

| Level       | Proves                                         | Runs against                           | When               |
| ----------- | ---------------------------------------------- | -------------------------------------- | ------------------ |
| Unit        | a pure rule or calculation                     | nothing: no database, no network       | every gate run     |
| Integration | one operation, through its real entry point    | real dependencies (a real database)    | every gate run     |
| End-to-end  | a critical flow, scripted                      | the built product                      | before merge       |
| Walk        | each "Done when" line, as a person would see it| the running product                    | before merge       |

## Tests

- **Every operation has an integration test** with a happy path and a denial or validation case.
  Call the operation through the real entry point (the router, the handler), not its function.
- **Do not mock what you own.** Use a real database of the same engine as production. Each test
  starts from a clean state and creates its own data.
- **A behaviour test is titled by role and outcome.** `receptionist sees cars due this week`,
  not `due list works`. The titles together answer "what does the product do now" (p-07).
- **Each "Done when" line maps to a test.** Tag the test with the Work Item (`@wi-<n>`), so a
  search for the tag lists the proof.
- **A test proves something.** No skipped or focused test in committed code. No test without an
  assertion. No test that only asserts a mock was called. The test fails without the change.
- **Critical flows are tagged** and run in the gate. Every page or command has at least one.
- **A threshold only goes up** (p-06).

## The walk

A walk is a manual test done by an agent: it operates the running product through the same
surface as a person, and checks each "Done when" line. The [walk skill](../skills/walk/SKILL.md)
holds the procedure.

| Product          | The walker drives                                      |
| ---------------- | ------------------------------------------------------ |
| Web application  | a real browser: click, type, read, wait                |
| Mobile app       | a simulator or an emulator                             |
| Command-line tool| a terminal: the real binary, real arguments            |
| API or library   | a real client call against a running instance          |

Rules of a walk:

1. **The walker is not the builder** (p-08). It gets the Work Item number and the place where
   the product runs. It never gets the plan, the diff or the builder's report.
2. **The default verdict is FAIL.** A line passes only when the walker saw the value that only
   the change produces.
3. **Evidence is causally downstream.** One capture per line (a screenshot, a terminal
   transcript, a response body), then read it back against the line. A login wall, a blank
   page, or a screen that a broken build also shows is a capture failure.
4. **No shortcut stands in for a person.** Sign in through the screens with seed data. An API
   call or a script does not replace a click.
5. **Walk the states around the line**: empty, denied, a reload, the second language or layout.
6. **A bug is reproduced on the main branch first**, so the "before" capture proves the bug.
7. **An error in the server log during a line fails that line.**

## What the project must provide

The root `AGENTS.md` has a `## Run and walk` section. Without it an agent cannot test its work.

| Line     | Says                                                                        |
| -------- | --------------------------------------------------------------------------- |
| Start    | the one command that starts the product locally, and how to choose a port   |
| Seed     | the command that creates test data, and the seed accounts                   |
| Sign in  | the steps to sign in as each role with seed data                            |
| Surface  | which tool drives the product (browser, simulator, terminal, HTTP client)   |
| Evidence | where captures go (a gitignored folder)                                     |

A product that cannot start with one command on a clean checkout is the first thing to fix. The
[adopt skill](../skills/adopt/SKILL.md) treats it as phase 1.

## Done

A change is done when: the merge set of gates is green at the head commit, every "Done when"
line has a test and a PASS in `walk.md` (at the head commit, or at the commit that a rebase
without conflicts carried to the head), the review verdict is `SHIP`, each deliberate limit has
a comment and a handoff, and the guides the change made wrong are corrected.
