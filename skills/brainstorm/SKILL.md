---
name: brainstorm
description: Think a whole new idea or a broad topic through with the owner as a product manager - frame the problem, mark evidence against assumptions, walk the product as it is today, reject what breaks a rule, and end with a brief and a numbered proposal of Work Items with the exact item commands. It writes nothing to the tracker. Use when the user has a new product or feature-area idea, asks to brainstorm, explore, break down or prioritise roadmap work, or asks "what should we build next". Skip for capturing one idea in a line (that is item add), for one feature that is already an item (that is shape), and for planning the build of a decided change (that is plan).
argument-hint: "<the idea, the topic or the goal>"
---

# Brainstorm with the product manager

Rules: [product](../../docs/product.md). This is the divergent step. You propose; `item`
creates. Do not create, move or edit a Work Item here. The urge to file one means the proposal
is ready.

## 1. Load the constraints

1. The root `AGENTS.md` (Never, Ask first), the ADR list, and `docs/product/brief.md` if it exists.
2. The tracker: open items, the iterations and their demo scripts, and closed items that match
   the topic. A candidate that repeats shipped work or an open item is dropped or reshaped.
3. For an existing product: the guides of the modules the topic touches.

## 2. Frame (a whole new idea)

Ask one question at a time, each with your best guess. Be direct; protect the product from
features nobody needs.

1. **Who** has the problem, in which role, how often?
2. **What do they do today?** Paper, another tool, nothing?
3. **What does it cost them?** Money, a customer, time.
4. **Why now?** What changed?
5. **What is the smallest product** whose one loop a customer can walk?
6. **What do we not know?**

Mark every claim about users as a finding with its source, or as an assumption `[A]`. With no
research, say so at the top: nothing here is a finding about real users.

With the Intent plugin installed, run its `strategize` skill for this step and keep its output.

## 3. Walk today (an existing product)

Use the product as the user in question, on the small screen and the large one. Write one table:
step, where, what happens, finding. Number the findings. A finding is something a user hits; an
opinion about style is not.

## 4. Propose

For each candidate answer four things before you propose it:

- **Who feels it.**
- **What is wrong or missing**, as a problem, with evidence if it exists.
- **Which iteration needs it**: the first one whose demo script cannot be walked without it.
- **"Done when" lines that can be observed.** "Cleaner" and "more robust" cannot.

Prefer the bug a customer would feel over the refactor that reads nicer. Reject by name a
candidate that breaks a rule or an ADR: quote the rule. Propose a new dependency, module or ADR
as a question for the owner, never as settled. Propose a new iteration only with its demo script.

No steps, no files, no estimates: those belong to the plan.

## 5. Write and hand over

1. For a new product: write `docs/product/brief.md` from
   [the brief template](../../templates/brief.md). Show it to the owner before anything else.
2. Emit the proposal as text, in priority order: for each item its type, its iteration and why,
   the problem, the "Done when" lines, its blockers. Then each problem that cannot be placed yet.
3. End with these two blocks and nothing after them:
   - **Summary**: one numbered line per item: title, iteration, type, the outcome.
   - **Commands**: `item add …`, `item iteration <n> <title>`, `item block <n> by <m>`, and
     `shape <n>` for each feature.

Never put a secret, a credential or real customer data in a proposal.
