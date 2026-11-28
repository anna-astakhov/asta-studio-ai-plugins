---
name: launch-check
description: Run the launch checklist for a client website before and right after it goes live, doing every check Claude can do itself and listing the ones Anna must do. Use when Anna says "launch check", "перевір перед запуском", "ми запустились", "is it ready to go live", or before creating a production release tag.
---

# Launch check

Checklist: `KB/platforms/web/launch-checklist.md`. Defaults the site should have: `KB/platforms/web/README.md`. Project-specific steps: the client repo's `AGENTS.md` and `docs/`.

## Before the release tag

1. Real values everywhere: production URL, site name, legal operator, analytics ids, form channels. No demo or `toConfirm` values remain (`grep -rn toConfirm src`).
2. Required images, favicon and social image exist.
3. The repo's checks pass (`checks-runner` agent).
4. `visual-checker` agent at 1440 / 768 / 390 px on the preview; fix blockers.
5. `asta-studio-core:design-audit` on the preview; fix auto-fix items, list the rest.
6. List for Anna what only she can do (domain, DNS, token permission, secrets), with exact clicks for the project's hosting (Cloudflare by default).

## After the release

Run what can be checked from the command line, and report each item as pass / fail / Anna to check:

- `curl -sI https://<host>` (200, HTTPS) and the other host variant (301 to the main one).
- `curl -s https://<host>/robots.txt` and `/sitemap.xml`; no `noindex` in the home page HTML.
- Preview-only routes (if any) return 404 in production.
- Privacy and imprint pages contain the real operator name.
- Social meta tags (`og:title`, `og:description`, `og:image`) present.

Items Anna checks on her phone and desktop: form submissions per channel, consent banner behaviour, analytics realtime, menu and anchors, PageSpeed Insights mobile scores.

## Record

Release tag, date and where the approvals are recorded, on the project card. A failure worth preventing next time: note it via `asta-studio-core:reflect`.

## Done when

- [ ] Every item is pass, or has an owner and a next step.
