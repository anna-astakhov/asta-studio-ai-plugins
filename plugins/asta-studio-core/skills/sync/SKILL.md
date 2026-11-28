---
name: sync
description: Bring everything up to date and saved in one go - pull the studio knowledge base and plugin repos, save and push Anna's unsaved work in the right form, make sure plugin auto-update is on and plugins are current, and report project repos with unsaved work. Use when Anna says "синхронізуй", "синхронізуй все", "sync", "онови все", "збережи все", at the start or end of a work day, or when the session-start note or doctor.sh reports something out of sync.
---

# Sync

Anna is new to git; this skill does git for her and explains briefly. Talk in her language. Ask before anything that could lose work. Never force-push, never discard changes without her explicit yes.

The studio folder is the parent of the KB path printed at session start (default `~/Developer/asta-studio`). Scripts live in the plugins repo clone: `<studio>/asta-studio-ai-plugins/scripts/`.

## 1. Check

Run `bash <studio>/asta-studio-ai-plugins/scripts/doctor.sh <studio>`. Show Anna a short summary: what is fine, what needs action. If the plugins repo is not cloned, run `SETUP.md` steps instead.

## 2. Studio repos (knowledge base, then plugins)

For each repo, in this order:

1. **Unsaved changes?** `git status --short`. Group the files by meaning and tell Anna in plain words what changed ("updated taste.md and added a project card"). Check nothing secret is included (see `asta-studio-core:save`).
2. **Plugins repo only:** if any file under `plugins/` changed, the plugin version must be bumped before pushing, or nobody receives the change. Bump the patch version of each changed plugin in both its `plugin.json` and `.claude-plugin/marketplace.json`, then run `claude plugin validate .` and `python3 scripts/check-versions.py` (compares with `origin/main`). Fix errors before continuing; GitHub runs the same check on every push.
3. **Commit** with a Conventional Commit, lowercase subject, one commit per topic (`docs(design): record typography preferences`, `fix(core): clarify sync steps`). Changes in the KB that need Anna's review (new ADR, constitution) go to a branch and a pull request instead; give her the link.
4. **Pull** `git pull --rebase`. If there is a conflict: stop, show both versions of the conflicting lines in plain words, ask which to keep, resolve, continue. Never guess.
5. **Push** `git push`. One line to Anna: "Збережено в GitHub: <repo>, <n> коміт(и)".

## 3. Plugins on this Mac

1. Auto-update must be on. If doctor reported it off: `python3 <studio>/asta-studio-ai-plugins/scripts/enable-autoupdate.py`, and explain in one line why it matters.
2. `claude plugin marketplace update asta-studio-ai-plugins`, then for each plugin doctor reported as behind: `claude plugin update <plugin>@asta-studio-ai-plugins`.
3. If anything was updated: tell Anna to type `/reload-plugins` (or start a new session).

If the `claude` command is not available in this shell, give Anna the equivalent `/plugin` steps instead.

## 4. Project repos (report, do not change)

Look one level deep in the folders Anna uses for projects (ask once where they are, remember it via `asta-studio-core:kb` on her project cards or in `KB/constitution/conventions.md`). For each git repo there, report unsaved files, unpushed commits and commits to pull. Offer to save each one with `asta-studio-core:save`; do it only for the ones she picks.

## 5. Finish

Run doctor again and show the final state: all `OK`, or what is left and why. If the same fix keeps coming back (for example auto-update turning off), add an entry to `KB/feedback/skill-backlog.md`.

## Done when

- [ ] Studio repos have no unsaved changes and match GitHub (or Anna chose to leave something).
- [ ] Auto-update on; plugins at the latest version.
- [ ] Project repos reported; chosen ones saved.
