---
name: migrate
description: Move an existing project that predates the studio setup onto the studio structure and workflow - audit the repo, agree the decisions with Anna, turn its existing docs into baseline OpenSpec specs, then rebuild it module by module on one migration branch and merge once everything is verified. Use when Anna says "міграція", "перебудувати проєкт", "рефакторинг усього", "migrate", "bring this repo into the studio", or when onboard part D finds a repo that needs more than moving rules and agents.
---

# Migrate

For a whole existing repo. A single refactor is a normal change (`spec` → `build`); a repo that only needs its rules and agents moved is `onboard` part D. Below, `KB/` is the studio knowledge base.

## 1. Audit (read-only)

1. Read the repo's `AGENTS.md` / `CLAUDE.md`, `docs/`, `.claude/agents/`, the build and test setup, and the project card in `KB/projects/`. Use the `repo-scout` agent for large repos.
2. Measure, do not guess: files and lines per folder, test counts and run time, files over ~300 lines, targets and platforms, language mode, CI, git branches.
3. Compare with the studio defaults: `KB/decisions/` (architecture, persistence, minimum version), `KB/constitution/conventions.md`, `KB/design/rules.md`, the platform page.
4. Write two lists: **what is sound and stays** (with evidence) and **what needs work** (problem → why it matters). Keep working code that has tests; a rewrite must earn its place.
5. Sort the product into **stable** and **changeable** parts. For an app still in development, ask Anna which parts will change (usually the mechanics and custom visuals; the system design and the user's data usually stay). The target architecture keeps the stable part (the user's data, its history, reference data, capture) apart from each changeable mechanic, so a mechanic can be changed, reset or deleted without touching the data that must survive. Mechanics refer to that data by ID, keep their own state where a reset cannot reach it, and get short specs and edge tests instead of detailed ones.

## 2. Decide with Anna

- Ask only what is hers to decide (what users see, money, accounts, irreversible steps, contradictions between the repo and the KB), at most 4 questions in one AskUserQuestion call, recommended option first, each option saying what changes for the product.
- Usual questions: rebuild in place on a migration branch or a new repo; platforms or features to drop; moving fully to the studio workflow; where CI runs; which parts will change; which data must always survive and which may reset; whether new mechanics wait for the new structure.
- Technical choices (layout, module names, test strategy) are Claude's: decide and say why in one line.

## 3. Write the plan into the KB

`KB/investigations/<YYYY-MM>-<project>-studio-migration.md` from the investigations template: question, observations, Anna's decisions with the date, target structure (a tree, plus the rules of the structure and the simplest version considered), the migration steps table, data safety, a skills and specs coverage table (need → covered by → gap and action), and an Outcome section. Add the index row, a milestone and resolved open questions on the project card, and new skill ideas in `KB/feedback/skill-backlog.md`. Save through a pull request (`asta-studio-core:save`).

## 4. Order of the steps

Each step is one OpenSpec change on `change/<name>`, with a pull request into `migration/<name>`. The app works after every step.

1. **Adopt the workflow** (`skip_specs`): English `AGENTS.md` (key decisions with their checks, commands, structure), `CLAUDE.md` → `See @AGENTS.md`, OpenSpec init (`spec` step 0), retire project agents that the plugins replace, CI and branch protection.
2. **Baseline specs**: turn the existing behaviour docs into `openspec/specs/<capability>/spec.md` as the product is today (requirements, scenarios, states): complete for the stable part, short and marked "expected to change" for mechanics. Each scenario names the test that guards it or is marked untested. Remove the old docs once moved; open questions stay in one file.
3. **Remove what was decided to go**, as its own change with REMOVED requirements.
4. **Restructure** folders and packages to the target layout with no behaviour change; update every script path.
5. **Separate stored data** when the user's data and mechanic state are woven together: a versioned migration, tested on a copy of real data, with a backup first. This is the only step that changes stored data.
6. **Move logic out of views and god objects**, one feature group per change, with tests landing in the same change. Mechanics move as they are; new mechanics come after the merge.
7. **Test audit**: every test maps to a scenario; duplicates and tests of deleted code go; gaps are filled. Fewer, meaningful tests beat a large count.
8. **Merge**: full check, screenshots of every state on `main` and on the branch side by side, a backup of user data on devices, Anna's own pass, then one pull request into `main`.

Rules while it runs: new feature work waits or lands on the migration branch; an urgent fix on `main` is merged into the branch the same day; history is never rewritten.

## 5. Record

After the merge: fill Findings and Outcome in the investigation, turn lasting choices into ADRs, update the runbooks and skills they affect (bump plugin versions), add the milestone to the project card, and offer `asta-studio-core:reflect` and `asta-studio-core:case-study`.

## Done when

- [ ] Investigation with decisions, structure, steps and coverage saved in the KB.
- [ ] Every step merged into the migration branch with green checks; Anna approved the final pass.
- [ ] Migration branch merged into `main`; ADRs, skills and the project card updated.
