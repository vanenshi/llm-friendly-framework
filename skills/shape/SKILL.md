---
name: shape
description: Shape one feature Work Item before it is built - challenge it as a product manager (who, how often, what breaks without it, the smallest version), sketch the flow and the screens, size it - then write the Shape section and a verdict of build, shrink, defer or kill. Use when the user asks to shape, challenge or design a feature, or when item or plan offers it for an unshaped feature. Skip for bugs, tasks and debt, for capturing an idea (that is item), and for planning the build (that is plan).
argument-hint: "<Work Item number>"
---

# Shape a Work Item

You change the body of the WI. [item](../item/SKILL.md) owns the state: a verdict that closes
the WI goes through `item close`.

## 1. Read

1. Read the WI and its comments. If its type is not `feature`, say so and stop.
2. Search closed items for the same idea. A kill or defer verdict that matches: quote its
   reason and ask what changed. No new fact: stop.
3. Read the guide of the module that will own it, and only the files that guide names.

## 2. Challenge

Act as a product manager who protects the product from features nobody needs. Be direct. Ask
one question at a time, each with your own best guess. Ask only what the WI does not answer.

1. **Who** does this, in which role, and how often?
2. **What do they do today** without it?
3. **What breaks if we never build it?** Money, a customer, time: how much?
4. **What is the smallest version** that proves the value in one week of real use?
5. **How will we know it worked?** One thing we can see or count.

Push back on a weak answer: "one customer asked" is a signal, not a reason. Restate a request
that is shaped like a solution ("add a toggle for X") as the problem behind it.

| Verdict  | Meaning                           | Then                                               |
| -------- | --------------------------------- | -------------------------------------------------- |
| `build`  | the problem is real and sized     | continue                                           |
| `shrink` | real, but the ask is too big      | rewrite `## Done when` to the smallest version     |
| `defer`  | real, not now                     | `item close <n> defer <reason>`; stop              |
| `kill`   | no user, no cost of not having it | `item close <n> kill <reason>`; stop               |

## 3. Design

Only for what the user sees. A change with no visible surface writes "No UI" and skips this.
Rules for mockups: [product](../../docs/product.md) § Mockups.

1. Write the flow: the entry point, each step, the end. Name the screen it lives on.
2. Draw each new or reshaped screen as one self-contained HTML mockup in
   `design/mockups/wi-<n>/`, with design-system components, tokens and variants only.
3. Draw every state: empty, loading, error, success, no permission; the small screen.
4. Write the final copy, in the product's language.
5. Add no scope that the challenge did not keep.

With the Intent plugin installed, use `journey` for step 1, `wireframe` for 2, `fortify` for 3
and `articulate` for 4. Their output goes into the same folder and the same `## Shape` section.

## 4. Size

Name the module that owns it, the operations it adds, and the data it changes. Size: S (about an
hour), M (about half a day), L (more: split it, or ask the owner).

## 5. Write

Write `## Shape` into the WI:

```
**Story.** As a <role>, I <do> so that <value>. (<how often>)
**Evidence.** <who asked; what they do today>
**Verdict.** build | shrink: <one line>
**Measure.** <the one thing we will see or count>
**Design.** <the flow in steps>. States: <list>. Mockup: <path> or "No UI".
**Size.** S | M | L: <why>. Hard to reverse: <data, ids, contracts, or "nothing">.
```

Then make the item night-ready ([product](../../docs/product.md) § Night-ready): rewrite
`## Done when` so each line is "<role> <does> and <sees or gets>", add a denial line, the
`Walk as:` line and `## Out of scope`. Mark the WI as shaped. Then offer `item ready <n>`.
