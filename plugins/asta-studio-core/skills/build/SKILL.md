---
name: build
description: Implement an agreed OpenSpec change task group by task group, showing Anna a visible result after each group and stopping for feedback. Use when Anna says "build it", "давай робити", "імплементуй", "go", after spec was agreed, or to continue an in-progress change. Stops on scope creep and proposes a spec update instead.
---

# Build

## 0. Load the change

1. `openspec list` to find in-progress changes; if more than one, ask which. `openspec status --change <name>`.
2. Read `openspec instructions apply --change <name> --json` and follow its instruction and context.
3. Read the change's `proposal.md`, `direction.md` (if any), `specs/`, `design.md`, `tasks.md`, and the repo's `AGENTS.md`.
4. Work on a branch: `change/<name>` (create it if needed; explain in one line the first time).

## 1. One task group at a time

For the next unfinished group in `tasks.md`:

1. Implement the tasks. Keep to the specs; reuse existing components and tokens; follow `KB/design/rules.md` for anything visual; no new runtime dependency without asking.
2. Mark each finished task `- [x]` in `tasks.md`.
3. Run the repo's checks for what changed (commands from `AGENTS.md`; for a larger change delegate to the `checks-runner` agent).
4. Show the visible result:
   - iOS: `asta-studio-ios:ios-preview` (screenshots light, dark, largest Dynamic Type).
   - Web: dev preview and screenshots at 1440 / 768 / 390 px (`visual-checker` agent from `asta-studio-web` if installed).
   - Run `asta-studio-core:design-audit` on what changed visually before showing it.
5. Commit: `feat(<area>): <what the group delivers>`.
6. Stop and ask Anna for feedback on what she sees. Apply small feedback now; anything new goes to step 2.

## 2. When the work grows

If feedback or discoveries add behaviour that is not in the specs, stop. Say what is new, and offer: (a) update the specs in this change (re-run `openspec validate`), (b) a follow-up change, or (c) drop it. Do not build unspecified behaviour.

## 3. When stuck

If the same problem fails twice, stop, explain what is known and what was tried, and propose a different approach. Do not loop.

## Teaching notes

When a step uses a concept marked `new` in `KB/learning/concepts.md` (a SwiftUI modifier pattern, a git branch, a test), add one sentence of why. Deep dives only on request (`asta-studio-core:explain`).

## Done when

- [ ] All task groups checked, checks pass, Anna saw the final result.
- [ ] Next step proposed: `asta-studio-core:finish`.
