# Design system gates

An agent that may style freely produces a new look on every screen: a different padding, a
one-off color, a button that is almost the standard one. A sentence in a guide does not stop
this. Static gates do: they leave the model only one way to build a screen, which is to use the
design system as it is.

## The one rule

**A design-system component owns its look. A call site places it and never restyles it.**

| A call site may                                              | A call site may not                                         |
| ------------------------------------------------------------ | ----------------------------------------------------------- |
| place: layout, gap, margin, width in its parent, position    | restyle: size, padding, type, color, border, radius, shadow |

A look that the component lacks becomes a **variant** on the component. Every call site that
wrote that look by hand moves to the variant in the same change.

- Wrong: a card with extra padding and centered text written at the call site.
- Right: an `EmptyState` component, or a `padding` variant on the card.

## The gates

Each row is one gate. Together they make "use the tokens and the components" the only path that
builds.

| Gate              | Fails when                                                          | Cheapest tool         |
| ----------------- | ------------------------------------------------------------------- | --------------------- |
| `no-raw-color`    | a color literal appears outside the token file                      | `patterns.conf`       |
| `no-palette-class`| a palette or arbitrary-value style class appears in product code    | `patterns.conf`       |
| `no-inline-style` | an inline style appears in product code                             | `patterns.conf`       |
| `no-restyle`      | a call site passes a non-layout style to a design-system component  | the stack's linter    |
| `tokens-defined`  | code uses a token that the token file does not define               | a project script      |
| `token-parity`    | a theme (light, dark) lacks a token that another theme defines      | a project script      |
| `contrast`        | a text and background token pair is below the contrast minimum      | a project script      |

`no-restyle` is an allowlist: a style that is not layout is a restyle. An allowlist is the
point. A deny list always misses the next property.

## How to add them

1. **Start with the pattern gate.** The first three gates are text rules; they need no plugin.
   See the stanzas in [`templates/patterns.conf`](../templates/patterns.conf).
2. **Use the linter of the component library when one exists.** For React with shadcn/ui,
   `@shadcn/lint` ships `no-restyle`, `no-raw-colors`, `no-arbitrary-values` and
   `no-inline-styles`. Other stacks: write the one `no-restyle` rule in the project's linter.
3. **Exempt the design-system folder itself.** The component definitions are the one place
   that may write style.
4. **Give the gate a test.** One file that must fail and one that must pass, run in the unit
   gate. A lint rule that silently stopped matching is worse than no rule.
5. **Adopt with a baseline.** Count today's findings, record the count, and let it only go down.

## What the guides say

The design system gets its own guide (`<design-system>/AGENTS.md`): the token file, the list of
components and their variants, the reserved colors, and the recipe "add a variant". The
[review](../skills/review/SKILL.md) blocks a diff that adds a suppression for one of these gates.

A line-based pattern cannot read a style that is built in a variable. Do not hide a restyle in
a variable; the review treats that as a weakened gate (p-06).
