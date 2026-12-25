# Product work: from an idea to an item an agent can build alone

The night run builds what the Work Item says. A vague item gives a wrong feature by morning. So
the product work happens before the item is `Ready`, with a person, and ends in an item that
needs no question.

```
a whole new idea ─► brainstorm ─► brief + proposed items ─► item add
a meeting        ─► meeting    ─► decisions (knowledge) + items
one feature item ─► shape      ─► verdict, flow, mockup, size ─► item ready (night-ready check)
```

## Example first

Weak: "Add reminders for customers."

Night-ready:

- Problem: a receptionist forgets to call customers whose service is due; the shop loses about
  one return visit per day.
- Done when: "receptionist opens the due list and sees every car due in the next 7 days";
  "receptionist sends one reminder and the row shows `sent`"; "technician opens the due list and
  is refused".
- Mockup: `design/mockups/wi-41/due-list.html`, with the empty, loading, error and denied states.
- Out of scope: automatic sending; a reminder history page.
- Walk as: seed account `receptionist`; needs two cars due this week (the seed has them).

A walker with only this item can say PASS or FAIL for each line. That is the test.

## Night-ready: the definition of a clear item

[`item ready`](../skills/item/SKILL.md) checks this list. [`night`](../skills/night/SKILL.md)
checks it again at set-up and parks an item that fails, before any code is written.

| #  | The item has                                                                                         |
| -- | ---------------------------------------------------------------------------------------------------- |
| 1  | a `## Problem` that names the role and what the problem costs                                         |
| 2  | `## Done when` lines of the form "<role> <does> and <sees or gets>"; none says "works correctly"      |
| 3  | at least one denial line where a permission matters                                                   |
| 4  | for a screen: a linked mockup that shows every state, with the final copy                             |
| 5  | a `## Out of scope` list, so the agent does not build the neighbour feature                           |
| 6  | no open question; every new dependency, module or data change it may add is named                     |
| 7  | a `Walk as:` line: the seed account, and the data the walk needs                                      |
| 8  | size S or M; an L item is split first                                                                 |
| 9  | its blockers linked                                                                                   |
| 10 | the whole behaviour: what the user sees and what the server enforces, never split in two items        |

An item states the **problem**, never the solution: no steps, no file list. The plan holds those.
An idea shaped like a solution ("add a cache") is restated as the problem it solves.

## Mockups

A mockup is the answer to "what does done look like" for a screen. The agent builds to it, and
the walker compares the product with it.

- One self-contained HTML file per screen, in `design/mockups/wi-<n>/`, linked from the item.
- Built with the design system only: its tokens, its components, its variants. A mockup that
  restyles a component teaches the build to restyle ([design system](design-system.md)).
- Every state is drawn: empty, loading, error, success, no permission. Small screen and, if the
  product has one, the second layout direction.
- The copy is final, in the product's language. Placeholder text becomes shipped text.
- It adds no scope that the challenge did not keep.
- The change that ships the item deletes the folder, or moves a screen worth keeping to
  `design/evidence/`.

A design tool helps here and is optional. With the [Intent](https://designwithintent.ai/) plugin
installed, the skills map to the steps like this:

| Step                               | Intent skill              |
| ---------------------------------- | ------------------------- |
| Frame a new idea                   | `strategize`              |
| The flow of one feature            | `journey`                 |
| The structure of a screen, mockup  | `wireframe`               |
| The copy                           | `articulate`              |
| The states and edge cases          | `fortify`                 |
| Audit the product as it is         | `evaluate`                |
| The handoff detail                 | `specify`                 |

Without it, [`shape`](../skills/shape/SKILL.md) does the same steps by its own procedure.

## A whole new idea

[`brainstorm`](../skills/brainstorm/SKILL.md) is the divergent step. It writes nothing to the
tracker; it ends with a proposal and the exact `item` commands.

- **Frame before features**: who, the problem, what they do today, why now, the smallest product.
- **The evidence rule**: every claim about users is marked as a finding (with its source) or as
  an assumption `[A]`. With no research, everything about users is `[A]`, and the brief says so.
- **Walk today**: for an existing product, use it first, as a user, and list findings per step.
  Findings become items; opinions do not.
- A candidate that breaks a rule of the root guide or an ADR is rejected by name, never
  quietly reshaped.
- The output for a new product is a brief, `docs/product/brief.md`, from
  [its template](../templates/brief.md): the owner's decisions and constraints in one place.

## Iterations and the demo script

An iteration (a milestone) is a set of items with one **demo script**: numbered steps that a
customer walks on the running product. An item goes in the first iteration whose demo cannot be
walked without it. An iteration with no customer-visible step is not an iteration.

The demo script is also the last walk of the night run for that iteration.

## Meetings

[`meeting`](../skills/meeting/SKILL.md) reads a transcript into two piles. What was decided goes
to `docs/knowledge/` (decisions, with the date and the source). Everything else (ideas, actions,
open questions) goes to the tracker as items. When unsure whether something was decided, it is
an item: a false decision costs more than a missed one. A transcript is never committed.
