---
name: finish
description: Close an implemented OpenSpec change properly - final review, merge, archive into the living specs, update the studio knowledge base and project card, and offer a short reflection. Use when Anna says "finish", "завершуємо", "готово, закриваємо", "archive", or after build completes all task groups.
---

# Finish

## 1. Verify

1. `openspec status --change <name>`: every task is `- [x]`. If not, list what is left and ask whether to finish it, move it to a follow-up change, or drop it.
2. Run the `checks-runner` agent; everything passes.
3. Run the `code-reviewer` agent on the branch diff; for UI changes also `design-critic` on the latest screenshots. Fix blockers; show Anna the rest with a recommendation.
4. Compare the result with each scenario in the change's specs; list any scenario that is not met.

## 2. Merge

- Push the branch and open a pull request (the `pr-shepherd` agent can do this). Title: Conventional Commit, lowercase.
- Merge when checks are green and Anna agreed. Explain in one sentence what the merge did the first few times.

## 3. Archive

- On `main` after the merge: `openspec archive <name> --yes`. This moves the change to `openspec/changes/archive/` and merges its spec deltas into `openspec/specs/`.
- `openspec validate --specs` and commit: `docs(spec): archive <name>`.

## 4. Update the knowledge base (only what changed)

Ask yourself each question; write only real changes, through `asta-studio-core:kb`:

- New or changed tokens or components that other projects could reuse? → `KB/design/`.
- A pattern that worked? → `KB/design/patterns/`.
- A decision another project will copy? → ADR in `KB/decisions/`.
- A platform pitfall? → `KB/platforms/<platform>/`.
- Milestone for the project card (`KB/projects/<repo>.md`): add the row.
- A concept Anna now handles herself? → offer to raise its level in `KB/learning/concepts.md`.

## 5. Reflect (offer, do not force)

Offer `asta-studio-core:reflect` in one line. If Anna plans a case study for this project, mention that this change's `direction.md` and screenshots are ready for `asta-studio-core:case-study`.

## Done when

- [ ] Merged, archived, specs valid.
- [ ] KB and project card updated or "nothing to update" stated.
- [ ] A 3-line summary to Anna: what shipped, what was learned, what is next.
