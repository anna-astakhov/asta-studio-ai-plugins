---
name: client-change
description: Handle a client's change request after a stage was approved (brief, moodboard, wireframe, design or a launched site) - decide whether it is in scope or an add-on, re-open the right stage, and keep the approval record straight. Use when Anna says "клієнт хоче змінити", "the client wants to change", "ще одна правка", forwards client feedback after an approval, or asks how to answer a client about extra work.
---

# Client change

Read: `KB/studio/client-lifecycle.md` (rules), the client repo's `apps/site/project/approval.json` and the project card in `KB/projects/`.

## 1. Pin down the request

Restate each requested change in one line. Group duplicates. Ask Anna only what is unclear.

## 2. Classify each item

| Class | Test | Handling |
|-------|------|----------|
| **Fix** | The delivered result does not match what was approved | Do it; no new approval |
| **In-scope revision** | Changes an approved stage but fits the package | New revision of that stage; client approves again in the review module |
| **Add-on** | Outside the package (new sections, extra language, copy changes after launch, new features) | Quote separately; nothing is built before the client agrees |

Show Anna the table with your classification and one-line reason each. She decides.

## 3. Reply to the client (if Anna wants)

Draft a short, friendly message in the client's language (never Russian): what will be fixed, what needs their re-approval and where, what is an add-on with a rough effort range. Anna sends it herself. Do not include prices unless Anna gives them.

## 4. Do the work

- Fixes and in-scope revisions: through the normal kit flow (branch, PR, preview, review module approval). The new approval supersedes the old one; never edit an old approval record.
- Add-ons: only after Anna confirms the client agreed.

## 5. Record

Add a milestone row on the project card ("revision 2 of wireframe approved", "add-on: second language agreed"). If the same kind of change keeps coming back across clients, suggest a `KB/feedback/kit-backlog.md` entry or a clearer package description in `KB/studio/services.md`.

## Done when

- [ ] Every item classified and agreed with Anna; client message drafted if wanted; work started on the right path; card updated.
