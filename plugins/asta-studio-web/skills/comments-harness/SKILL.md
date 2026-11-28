---
name: comments-harness
description: Install and wire up comments-harness (https://github.com/denysosadchyi/comments-harness) in a web project, so Anna clicks an element on her own dev server, writes one sentence about what is wrong, and an agent applies the fix. Use when Anna says "install comments-harness", "add the visual comments plugin", "set up click-to-fix", "постав коментарі на сайт", wants the same click-to-annotate flow as in another project, or when an existing install fails (notes stuck, watchdog idle, overlay not showing).
---

# comments-harness

A self-hosted plugin: a note server (`:4747`), a verdicts server (`:4748`), an MCP bridge, a watchdog that runs `claude -p ... --dangerously-skip-permissions` per note, and a React overlay mounted only in the dev build. Exact scripts, recipes per framework and known traps are in [`reference.md`](reference.md) next to this file.

## 0. Is this the right target?

It gives an agent unattended write access to the working tree. Install only into a project that:

- has a local dev server Anna runs and browses on her Mac;
- is a git repo with at least one commit (if not: `git init` and commit first - that is the undo button);
- is being iterated on visually, not a production server.

Say the `--dangerously-skip-permissions` behaviour plainly to Anna once, before installing.

## 1. Clone

`git clone https://github.com/denysosadchyi/comments-harness comments-harness` in the project root. If `comments-harness/` already exists, check `harness.config.json` → `projectRoot` points at this project.

## 2. Mount the overlay, dev only

The one project-specific step. Follow the recipe for the stack in `reference.md` → Framework notes (Vite + React, Next.js, plain HTML). Before mounting, check `overlay/annotator.tsx` for the two copy-paste artifacts in `reference.md` (`react-router-dom` import, `pathname === '/'` guard). Check them on every install.

## 3. Setup

`node comments-harness/setup.mjs` (idempotent). On macOS there is no systemd: ignore `generated-units/`.

## 4. Fix the `claude` path up front

The executor defaults to `~/.local/bin/claude`. Resolve the real path and export `WATCHDOG_CLAUDE` in the start script (see `reference.md`). Otherwise every note fails silently.

## 5. Start scripts

Write `scripts/harness-start.sh`, `harness-stop.sh`, `harness-status.sh` from `reference.md`, `chmod +x`, and add npm scripts `harness:setup`, `harness:start`, `harness:stop`, `harness:status`.

## 6. Project context for the executor

The watchdog tells the executor to read the project's `AGENTS.md`/`CLAUDE.md`. Make sure it says where shared styles and tokens live, the repeating screen or section families, and how to lint or type-check the project's own files. Exclude `comments-harness/` from the project's lint config.

## 7. Verify before handing back

1. Both servers answer: `curl -s localhost:4747/health`, `curl -s localhost:4748/health`.
2. Dev server running, page loaded, overlay rendered (a shadow-root host on `document.body`).
3. Production build contains none of `comments-harness`, `DevAnnotator`, `html2canvas`.
4. One test note through the API completes the loop (`reference.md` → End-to-end test note), then delete it.
5. Git has at least one commit.

## Handing off

Tell Anna, in her language, the commands she runs in her own terminal (the browser must reach `localhost` on her Mac, so never run these through a remote bridge):

```sh
npm run harness:setup   # once
npm run harness:start   # each session
npm run dev             # the usual dev server, separate terminal
```

Hotkeys: **Alt+A** aim at an element, **Alt+S** aim at a gap, **Ctrl/⌘+Enter** send. Review queue: `<dev server>/fixlog.html`. A note stuck "waiting" after a failed run: reply anything in that note to make it eligible again.

## Done when

- [ ] All five verification checks pass.
- [ ] Anna has the commands and hotkeys, and knows edits land without per-note confirmation.
- [ ] The project card in `KB/projects/` mentions comments-harness under "Where things live".
