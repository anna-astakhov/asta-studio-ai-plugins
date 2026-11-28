---
name: client-kickoff
description: Start a new client website - turn everything known about a lead into a brief, a package choice and the kit's setup files, then create the client repo from the web kit. Use when Anna says "новий клієнт", "new client", "клієнт хоче сайт", forwards a client's messages, links or files, or asks to prefill the brief or setup.
---

# Client kickoff

Read first: `KB/runbooks/new-web-client-project.md`, `KB/studio/services.md`, `KB/studio/client-lifecycle.md`. In the kit repo: `AGENTS.md`, `docs/new-project.md` sections 1–4, and the brief and setup schemas in `apps/site/project/` and `apps/site/src/project/`.

## 1. Understand the lead (Claude)

From everything Anna sends (messages, links, files, the client's current site):

- Business, audience, goal of the site, deadline, budget signals.
- Content that exists vs content to be written.
- Facts that cannot be verified (prices, numbers, testimonials, claims): mark `toConfirm`.

## 2. Close the gaps (one message to Anna)

- Up to 5 questions with suggested defaults, only those that change the package, the scope or the setup.
- Recommend a package (landing, business, Shopify; WordPress only if the client requires it) and why, in two lines. Name what is out of scope.
- If Anna wants, draft a short message to the client with the remaining questions, in the client's language (never Russian).

## 3. Accounts

Using `KB/platforms/shared/accounts-and-ownership.md`, list who will own the domain, hosting, analytics and lead inbox, and what Anna must ask the client for.

## 4. Create the project from the kit

- **Anna** creates the repo with **Use this template** and adds the secrets (kit runbook sections 1–2; give the exact clicks and the repo name rule).
- Claude clones it, prefills `apps/site/project/brief.json` and `setup.json` from steps 1–3 (`toConfirm` where unsure), runs the kit's checks, opens a pull request.
- Anna reviews and approves in the Project panel (`/review/project`); the approval PR is merged.

## 5. Register

Create `KB/projects/<repo>.md` from the template (type `client`, package, status `active`, milestones: lead, setup approved) and add it to the registry table, via `asta-studio-core:kb`. No client personal data in the KB.

## Done when

- [ ] Brief and setup approved in the client repo.
- [ ] Project card exists.
- [ ] Next step named: moodboard in the review module.
