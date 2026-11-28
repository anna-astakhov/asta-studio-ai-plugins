---
name: client-change
description: Handle a client's change request after a stage was approved (brief, moodboard, structure, design or a launched site) - decide whether it is a fix, an in-scope revision or an add-on, re-open the right stage, and keep the approval record straight. Use when Anna says "клієнт хоче змінити", "the client wants to change", "ще одна правка", forwards client feedback after an approval, or asks how to answer a client about extra work.
---

# Client change

Read: `KB/studio/client-lifecycle.md` (rules), the client repo's `docs/approvals.md` and the project card in `KB/projects/`.

## 1. Pin down the request

Restate each requested change in one line. Group duplicates. Ask Anna only what is unclear.

## 2. Classify each item

| Class | Test | Handling |
|-------|------|----------|
| **Fix** | The delivered result does not match what was approved | Do it; no new approval |
| **In-scope revision** | Changes an approved stage but fits the agreed scope | New revision of that stage; the client approves again on a preview link |
| **Add-on** | Outside the agreed scope (new sections, extra language, copy changes after launch, new features) | Anna agrees terms with the client; nothing is built before the client agrees |

Show Anna the table with your classification and one-line reason each. She decides. Give a technical effort estimate if useful; never prices or terms.

## 3. Reply to the client (if Anna wants)

Draft a short, friendly message in the client's language (never Russian): what will be fixed, what needs their re-approval and where, what is extra work. Anna sends it herself.

## 4. Do the work

- Fixes and in-scope revisions: through the normal flow (OpenSpec change or quick fix, branch, PR, preview). Record the new approval in `docs/approvals.md`; it supersedes the old one. Never edit an old approval entry.
- Add-ons: only after Anna confirms the client agreed.

## 5. Record

Add a milestone row on the project card ("structure revision 2 approved", "add-on: second language agreed"). If the same kind of change keeps coming back across clients, suggest a note via `asta-studio-core:reflect`.

## Done when

- [ ] Every item classified and agreed with Anna; client message drafted if wanted; work started on the right path; approvals and card updated.
