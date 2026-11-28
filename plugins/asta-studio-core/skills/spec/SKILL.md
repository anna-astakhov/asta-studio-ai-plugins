---
name: spec
description: Write an OpenSpec change with the studio schema asta-studio (proposal → direction → specs → design → tasks) before building new behaviour, a new screen or flow, or a refactor worth reviewing, in an iOS app or the web kit. Use when Anna says "spec", "спека", "let's plan this feature", "розпиши", after an explore session, or when start chose the Change lane. Also initialises OpenSpec in a repo that has none. Not for web client copies (they use review approvals) or quick fixes.
---

# Spec

Uses the OpenSpec CLI (`openspec`). Files in this skill's folder: `schema/asta-studio/` (the schema) and `config.template.yaml`. Below, `KB/` is the studio knowledge base.

## 0. Make sure OpenSpec is set up (first time per repo)

If the repo has no `openspec/config.yaml`:

1. Check `openspec --version`. If missing, give Anna the install command from the plugins README and stop.
2. `openspec init --tools none --no-animation --no-copilot-cloud .` (no tool skills: this plugin drives OpenSpec).
3. Copy this skill's `schema/asta-studio/` folder to `openspec/schemas/asta-studio/`.
4. Write `openspec/config.yaml` from `config.template.yaml`, filling the placeholders from the repo and its card in `KB/projects/`. Show Anna the `context` block before saving.
5. `openspec schema validate asta-studio`, then commit: `chore: set up openspec with the asta-studio schema`.
6. If the repo already has `openspec/schemas/asta-studio/` and this skill's copy is newer (diff them), offer to update it.

## 1. Clarify (at most 5 questions)

- Read the request, any exploration notes (`docs/explorations/`), the relevant existing specs (`openspec list --specs`, then `openspec show <spec> --type spec`), and the project's `AGENTS.md`.
- Ask only questions whose answer changes the specs, the approach or the task list; at most 5, one message, each with a suggested default. Anna can answer "defaults".

## 2. Create the change

- Name: kebab-case verb phrase, e.g. `add-habit-list`. `openspec new change <name>`.
- For each artifact in order, run `openspec instructions <artifact> --change <name> --json` and follow the returned `instruction`, `template` and rules exactly; write the file to `outputPath`.
  - `proposal` — include Out of scope and Simplest version.
  - `direction` — only for visible UI or UX. Move existing exploration notes here instead of rewriting. For non-UI changes, skip it and say so.
  - `specs` — states and accessibility scenarios are required for UI.
  - `design` — only the decisions that matter; skip sections that would restate the proposal.
  - `tasks` — thin visible slices, each verified with a screenshot for UI.
- `openspec validate <name>` and fix every error.

## 3. Critique (gate)

- Run the `spec-critic` agent on the change folder. For UI changes with a direction, also ask `design-critic` to review `direction.md` against `KB/design/taste.md` and the platform checklist.
- Fix blockers; list the rest for Anna with a recommendation each. Add a `## Critique log` section at the end of `design.md` (date, critic, finding, resolution).

## 4. Agree

- Show Anna a short summary in her language: what will be built, what will not, the simplest version, open risks, number of task groups.
- On her yes, commit the change: `docs(spec): propose <name>`. Next step: `asta-studio-core:build`.

## Teaching notes

The first two times, explain in one sentence each: what a requirement and a scenario are, and why the spec is agreed before code. Then check `KB/learning/concepts.md` and stop repeating it.

## Done when

- [ ] `openspec validate <name>` passes; critics' blockers resolved.
- [ ] Anna agreed; change committed.
