---
status: open # open -> planned (a plan consumes it) -> deleted when the work lands or is refused
date: YYYY-MM-DD
origin: <plan path, or "found during <task>">
---

# Handoff: <one-line title>

A handoff is out-of-scope work found during a task. A fresh session with no memory of yours
must be able to act on it. Short bullets, exact text, no prose walls.

## Context

<Which task surfaced this, and why it was out of scope there.>

## Problem

<What is wrong or missing. Evidence as `path:line`, error text verbatim, the failing command
and its output. A claim without a pointer is a hint, not a finding.>

## Contract

<The expected behaviour or the shape of the fix.>

## Acceptance

- [ ] `<command>` → `<expected output>`
