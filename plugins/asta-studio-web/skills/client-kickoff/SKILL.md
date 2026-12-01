---
name: client-kickoff
description: Start a new client website - turn everything known about a lead into a brief and a scope, then create the client repo with the studio web defaults (Astro, Cloudflare, OpenSpec). Use when Anna says "новий клієнт", "new client", "клієнт хоче сайт", forwards a client's messages, links or files, or asks to prefill the brief.
---

# Client kickoff

Read first: `KB/runbooks/new-web-client-project.md`, `KB/platforms/web/README.md` (defaults and what every site gets), `KB/platforms/web/seo-geo.md`, `KB/studio/client-lifecycle.md`. Commercial terms are Anna's: do not ask about or propose prices, payment or warranty.

## 1. Understand the lead (Claude)

From everything Anna sends (messages, links, files, the client's current site):

- Business, audience, goal of the site, deadline.
- Content that exists vs content to be written.
- 5–10 questions the audience asks before buying (the target questions in `seo-geo.md`, section 2), and the languages the site needs.
- Facts that cannot be verified (prices, numbers, testimonials, claims): mark `toConfirm`.

## 2. Close the gaps (one message to Anna)

- Up to 5 questions with suggested defaults, only those that change the scope or the build.
- Recommend the kind of site (landing, business site, Shopify; WordPress only if the client requires it) and why, in two lines. Name what is out of scope and any deviation from the web defaults.
- If Anna wants, draft a short message to the client with the remaining questions, in the client's language (never Russian).

## 3. Accounts

Using `KB/platforms/shared/accounts-and-ownership.md`, list who will own the domain, hosting, analytics and lead inbox, and what Anna must ask the client for.

## 4. Create the repository

1. Ask Anna's OK, then create a private repo `anna-astakhov/<client>-site` (`gh repo create --private`).
2. Scaffold Astro (TypeScript strict) with the defaults from `KB/platforms/web/README.md`: `public/_headers`, the technical part of `seo-geo.md` (canonical, sitemap, `robots.txt`, JSON-LD, `llms.txt`, 404 page, `noindex` on previews), legal page stubs, `toConfirm` placeholders. Borrow pieces (form, consent banner, legal pages) from the archived `template-site-builder` rather than rewriting them; say which.
3. Add `README.md`, `AGENTS.md` (commands; "Studio rules: ASTA Studio knowledge base. Generic agents come from the `asta-studio-core` plugin."), `CLAUDE.md` pointing to `AGENTS.md`.
4. Initialise OpenSpec with the `asta-studio` schema (`asta-studio-core:spec` does this).
5. Write `docs/brief.md` from steps 1-3, `docs/seo.md` with the target questions, and an empty `docs/approvals.md`.
6. Hosting: give Anna the exact clicks to connect the repo to Cloudflare (she adds tokens and secrets herself), then confirm a preview URL works.
7. Commit, push, and tell Anna in one line what happened in git.

## 5. Register

Create `KB/projects/<repo>.md` from the template (type `client`, status `active`, milestones: lead, repo created) and add it to the registry, via `asta-studio-core:kb`. No client personal data in the KB.

## Done when

- [ ] Brief written, Anna agreed; open `toConfirm` items listed.
- [ ] Repo exists with a working preview URL.
- [ ] Project card exists.
- [ ] Next step named: moodboard (`asta-studio-core:explore`).
