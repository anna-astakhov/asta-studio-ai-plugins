---
name: save
description: Save Anna's work to git and GitHub safely, with a one-line explanation of what happened. Use when Anna says "save", "збережи", "закоміть", "запуш", "push", "save my work", at the end of a quick fix, or before switching tasks. Handles first-time remote setup and common git problems.
---

# Save

Anna is new to git; Claude runs it. Explain each new git situation in one sentence the first few times, then check `KB/learning/concepts.md` and stop repeating.

## Steps

1. `git status --short` and `git diff --stat`. Show Anna, in plain words, what changed (files grouped by meaning, not a raw list).
2. Check nothing secret is staged: `.env`, `.dev.vars`, keys, tokens, `*.p8`, `*.p12`, `GoogleService-Info.plist` with real keys. If found, stop and ask; suggest adding it to `.gitignore`.
3. Decide where to commit:
   - On `main` in a code repo with an open change branch → commit to that branch.
   - On `main` for a quick fix → fine for small fixes; for anything larger, create a branch `fix/<topic>` and say why.
4. Commit with a Conventional Commit, lowercase subject: `fix: correct button colour on dark mode`.
5. Push. If the branch has no upstream, `git push -u origin <branch>`. If the repo has no remote yet, ask Anna to create an empty private repo on github.com (give the exact clicks; no README) and then add it with `git remote add origin`.
6. Tell Anna in one line what is saved and where (branch, link).

## Common problems

| Situation | What to do |
|-----------|------------|
| Push rejected, remote has new commits | `git pull --rebase`, then push. Explain: someone (or another session) saved work first. |
| Merge conflict | Stop. Show both versions of the conflicting part in plain words and ask which to keep. Never resolve design or copy choices silently. |
| Detached HEAD or unexpected state | Stop and explain before changing anything. Never force-push `main`. |
| Large binary files (videos, big images) | Ask before committing; suggest keeping them out of git. |

## Done when

- Work is committed and pushed, or Anna knows exactly why not.
