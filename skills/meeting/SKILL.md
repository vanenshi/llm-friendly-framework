---
name: meeting
description: Read a meeting transcript or voice-note summary into the project - what was decided goes to the knowledge base with its date and source, and every idea, action and open question becomes a Work Item. Use when the user pastes a transcript or meeting notes, or asks to save, write up or process a meeting. Skip for one product decision stated outside a meeting (write it to its owning document), for one idea (that is item add), and for exploring a new idea (that is brainstorm).
argument-hint: "<transcript or its path>"
---

# Meeting → decisions and Work Items

A meeting leaves no note of its own in the repository. Rules: [product](../../docs/product.md)
§ Meetings.

1. **Read the whole transcript.** Names and terms from a recording may be misheard: map each to
   the project's own word. Find the date.
2. **Sort into two piles.**
   - **Decided**: both sides agreed, the owner said "we do X", or a fact was stated as true. A
     trial is a decision; write "trial".
   - **Not decided**: ideas, actions, open questions, wishes, bugs. When unsure, it goes here.
3. **Write the decisions** in `docs/knowledge/`: edit the entry that owns the topic or add one,
   one line per decision in `docs/knowledge/decisions.md` (date, decision, source), and move a
   decision this one replaces to a Superseded list. English, with the original term in
   parentheses where the exact word matters.
4. **Update the tracker** through [item](../item/SKILL.md). Search first. Add a comment to an
   open item that matches; otherwise `item add`, with the open points as questions in
   `## Sources`.
5. Link the items from the knowledge entries. Report every item number and every decision line.

## Never

- Commit a transcript or a recording.
- Put a secret, a phone number or customer personal data in the knowledge base or in an item.
- Write an idea, an action or an open question into `docs/knowledge/`.
- Change a product rule in a document from a meeting alone: it lands through its item.
