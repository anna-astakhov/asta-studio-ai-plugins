---
name: launch-check
description: Run the launch checklist for a client website before and right after it goes live, doing every check Claude can do itself and listing the ones Anna must do. Use when Anna says "launch check", "перевір перед запуском", "ми запустились", "is it ready to go live", or before creating a production release tag.
---

# Launch check

Two checklists, both apply: `KB/platforms/web/launch-checklist.md` (studio) and the kit's `docs/new-project.md` sections 6–9 (exact kit steps).

## Before the release tag

1. `setup.json` has real values: production URL, site name, legal operator, analytics ids, form channels. No demo or `toConfirm` values remain (`grep -rn toConfirm apps/site`).
2. Required images, favicon and social image exist.
3. The kit's checks pass (`checks-runner` agent).
4. `visual-checker` agent at 1440 / 768 / 390 px on the preview; fix blockers.
5. List for Anna what only she can do (domain, DNS, token permission, secrets), with the kit runbook's exact clicks.

## After the release

Run what can be checked from the command line, and report each item as pass / fail / Anna to check:

- `curl -sI https://<host>` (200, HTTPS) and the other host variant (301 to the main one).
- `curl -s https://<host>/robots.txt` and `/sitemap.xml`; no `noindex` in the home page HTML.
- `/review` returns 404 in production.
- Privacy and imprint pages contain the real operator name.
- Social meta tags (`og:title`, `og:description`, `og:image`) present.

Items Anna checks on her phone and desktop: form submissions per channel, consent banner behaviour, analytics realtime, menu and anchors, PageSpeed Insights mobile scores.

## Record

Release tag, date and approved setup revision on the project card. Failures that came from the kit go to `KB/feedback/kit-backlog.md`.

## Done when

- [ ] Every item is pass, or has an owner and a next step.
