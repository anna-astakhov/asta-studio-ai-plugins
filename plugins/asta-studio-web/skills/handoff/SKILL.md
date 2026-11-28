---
name: handoff
description: Close a client website project - confirm account ownership, draft the written handoff note for the client, guide a repository or hosting transfer if agreed, and record the contract snapshot. Use when Anna says "handoff", "передача клієнту", "віддаємо проєкт", "закриваємо проєкт", or after a successful launch check.
---

# Handoff

Follow `KB/runbooks/client-handoff.md` (studio checklist) together with the kit's `docs/new-project.md` section 10.

## 1. Confirm the arrangement

Ask Anna (if not on the project card): does Anna keep hosting and care, or is everything transferred? What is the warranty period?

## 2. Accounts

Walk through the account table from `KB/platforms/shared/accounts-and-ownership.md` for this project; mark each as done or list the exact step for Anna or the client.

## 3. Handoff note (Claude drafts, Anna sends)

In the client's language (never Russian), short and friendly:

- Live URL.
- Where leads arrive and how to change recipients.
- How to request changes, and how a change is shipped.
- What is not included and is available as an add-on.
- How long review links stay available; the warranty period.
- Tips that help them get found (consistent name, city, phone and prices across the site, Google Business Profile and social profiles; ask happy customers for reviews).

## 4. Transfer (only if agreed)

Give Anna the exact steps from the runbook (secrets recreated in the client's accounts first, then GitHub transfer, then redeploy from the client's account). Never ask for secrets in chat.

## 5. Records and close

- Project card: status `live` or `care`, release tag, date, approved setup revision, warranty end date.
- Calendar reminder text for Anna: when the warranty ends, delete the preview resources (names from the kit runbook).
- Offer `asta-studio-core:reflect` and `asta-studio-web:promote-to-kit` for anything reusable.

## Done when

- [ ] Accounts confirmed, note drafted, records on the card, reflection offered.
