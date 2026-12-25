# Documents: one home per fact

Every durable fact has one owning file. Every other file points at it. A second copy drifts, and
the next session builds against the stale one.

**Trust order: code, then tests, then documents.** Before you build on a claim in a document,
check it against the path it names. If a document and the code disagree, the code is right: fix
the document.

## The map

| File                              | Owns                                                              | Changes when                                 |
| --------------------------------- | ----------------------------------------------------------------- | -------------------------------------------- |
| `AGENTS.md` (root)                | the index: scopes, gate commands, Always / Ask first / Never      | a rule for the whole repository changes      |
| `<scope>/AGENTS.md`               | where things live in that scope, recipes, incidents               | code in that scope makes it wrong            |
| `CLAUDE.md` (any scope)           | one line: `@AGENTS.md`                                            | never                                        |
| `README.md`                       | for people: what the product is and how to run it                 | setup steps change                           |
| `ARCHITECTURE.md`                 | the current shape: the request path, the cross-cutting parts      | a cross-cutting shape changes                |
| `REVIEW.md`                       | what the reviewer checks, the severities, the output format       | a review rule is added or corrected          |
| `gates.conf`, `patterns.conf`     | every gate and every forbidden pattern                            | a rule becomes a gate                        |
| `docs/adr/NNNN-<slug>.md`         | one major architecture decision that code cannot show             | such a decision is made; numbers append-only |
| `docs/lessons/<date>-<slug>.md`   | one mistake and the rule it produced                              | a repeated mistake teaches a rule            |
| `docs/product/brief.md`           | the product frame and the owner's decisions and constraints       | the owner decides something                  |
| `docs/knowledge/`                 | what meetings settled, with date and source                       | through the `meeting` skill                  |
| `design/mockups/wi-<n>/`          | the mockup of one Work Item, until it ships                       | deleted by the change that ships the item    |
| test titles                       | what the product does now                                         | behaviour changes                            |
| the tracker                       | what is not built yet, and the state of the work                  | through the `item` skill only                |
| `.agents/handoffs/<date>-<slug>.md` | out-of-scope work nobody has picked up                          | deleted when the work lands or is refused    |
| `.agents/plans/` (gitignored)     | plans of work in progress                                         | status flips: draft, approved, done          |
| `.agents/night/<date>/` (gitignored) | the state and the evidence of one night run                    | during the run                               |

Templates for these files are in [`templates/`](../templates).

## Rules

- **Before you write, find the owner.** If two files would say the same thing, one of them
  gets a pointer.
- **No retelling of code.** No API shape, field list or flow steps in Markdown. Write pointers
  (`path`, a test name) and intent.
- **Move or delete a document and fix every pointer in the same change.** Search the
  repository for the file name first.
- **An ADR is for architecture only.** A product rule lives in a test. A domain limit lives
  in a comment on the one module that owns it.
- **A lesson without a rule is a story.** Name the rule and where it now lives (a gate, a guide
  line, a review check). If you cannot, do not file it yet.
- **A gitignored file written inside a worktree is lost with the worktree.** Write plans,
  night state and local settings in the main checkout.
- **Never commit a path that names a home directory or one machine.**
