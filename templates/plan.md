---
status: draft # draft -> approved -> done
date: YYYY-MM-DD
item: <Work Item number>
approved_by: <the owner, or "plan review APPROVE, <date>">
---

# <Plan title>

Tables and short bullets. No paragraph longer than 3 sentences. Each fact in one section.
Leave out a heading that would be empty.

## 1. Goal and scope

<Two to four sentences: what changes and why.>

**In scope:**

**Out of scope:** <item: the one-line reason>

## 2. Done when → proof

| "Done when" line (from the Work Item) | Test (file: "title")        | Walk step              |
| ------------------------------------- | --------------------------- | ---------------------- |

## 3. Assumptions and open questions

**Safe assumptions:**

**Blocking (resolve before approval):**

## 4. Tasks

One task is one coherent unit that can be checked. Order them so each builds on the last.

- [ ] **A1. <short imperative title>**
  - Files: `<path>`, `<path>` (new)
  - Change: <one or two lines>
  - Check: `<the narrowest command that proves it>`

## 5. Risk and rollback

| Risk | Severity | Mitigation |
| ---- | -------- | ---------- |

- **Rollback:** <how to undo>
- **Irreversible:** <data or contract changes; leave out if none>

## 6. Decisions

<"No ADR needed", or the ADR bullets: title, invariants, where it lives.>

## Execution log

<Filled in by the build: files changed, check results, each divergence and how it was settled.>
