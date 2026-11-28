---
name: kb
description: Read, update or audit the ASTA Studio knowledge base (the asta-studio-knowledge-base repo). Use when Anna says "update the KB", "запиши в базу знань", "онови базу", "що ми знаємо про…", when another skill needs to write a studio fact, decision, pattern, project card or learning entry, or for a periodic audit of stale or broken docs ("audit the KB", "перевір базу знань").
---

# Knowledge base

The KB path and version are printed at session start (default `~/Developer/asta-studio/asta-studio-knowledge-base`). The session-start hook already pulled the latest KB when it could; if it reported that it could not, read from the local copy and suggest `asta-studio-core:sync`. Its `AGENTS.md` and `README.md` hold the rules; follow them.

## Read

- Find the one page that answers the question (layout in the KB `README.md`); read only that page.
- Quote the fact with its file path. If the KB says `Not yet documented`, say so; never fill the gap with a guess.

## Update

1. `git -C <KB> pull --rebase` first.
2. Find the single page where the fact belongs ("one fact, one place"). If the fact exists elsewhere, replace the copy with a link.
3. Edit. Update the doc header: `Last reviewed: <today>`. Keep `Status: draft` unless Anna reviewed it.
4. Update index tables if a file was added (projects, decisions, investigations, portfolio, patterns, references).
5. Show Anna a 1–3 line summary of the change.
6. Commit and push:
   - Small fact fix: straight to `main`, e.g. `docs(design): add preferred heading fonts`.
   - New doc, ADR, constitution change: branch + pull request; give Anna the link.

Never write secrets, tokens, client personal data, or a whole project's specs into the KB.

## Audit (on request, or suggested monthly)

Report, do not fix silently:

- Docs with `Last reviewed` older than 90 days.
- Broken relative links (`grep -o '](\([^)]*\.md\)' ` and check each target exists).
- `Not yet documented` count per folder, with the open questions that could be answered now.
- Facts duplicated across pages.
- Project cards whose status disagrees with the repo (no commits for 60 days but `active`).
- Skills in `asta-studio-ai-plugins` that mention KB paths which no longer exist.

Then propose fixes as a short list for Anna to approve.

## Done when

- The question is answered with a path, or the change is committed and summarised, or the audit report is delivered.
