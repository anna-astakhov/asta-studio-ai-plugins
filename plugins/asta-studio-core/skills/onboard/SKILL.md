---
name: onboard
description: Interactive onboarding of Anna into the ASTA Studio workflow - checks the setup, interviews her to fill the knowledge base, moves her existing personal skills and repos (rules, agents) into the studio structure, and ends with a first real task. Use when Anna says "онбординг", "давай онбординг", "onboard", "set me up", "налаштуй", when the session-start note says the knowledge base was not found, or when she wants to bring an existing project, skill, rules or agents into the studio. Can resume where it stopped.
---

# Onboard

## How to run it

- Talk to Anna in Ukrainian (English if she writes in English), never Russian. Files are written in English.
- **Interactive, one step at a time.** Use the question tool (AskUserQuestion) for every choice: 2–4 options, the recommended one first, examples she can react to instead of blank questions. Free-text questions only when options make no sense (e.g. "name three apps you admire").
- Before each part: one or two sentences on what it does and why it helps her. After each part: a 3-line summary of what was written and where.
- Keep a progress line at the top of each message: `Онбординг: ✅ перевірка · ▶ інтерв'ю (3/7) · ☐ скіли · ☐ репо · ☐ перша задача`.
- Anna can stop any time ("пауза"). Save what is done (`asta-studio-core:sync`). To resume, find what is still `Not yet documented` in the KB and continue from there; no separate state file.
- Never invent answers. If Anna does not know yet, leave `Not yet documented` with the open question.
- Below, `KB/` is the studio knowledge base.

## Step 0. Welcome and map

Show the map: five parts, about 60–90 minutes in total, can be split across days.

| Part | What | Time |
|------|------|------|
| A | Setup check | 5 min |
| B | Interview: fills the knowledge base | 30–40 min |
| C | Your personal skills move into the marketplace | 15–20 min |
| D | Your existing repos move to the studio structure | 15–20 min |
| E | Everyday phrases and the first real task | 10 min |

Ask: start from A and go in order (recommended), or pick a part.

## Part A. Setup check

1. Run `bash <studio>/asta-studio-ai-plugins/scripts/doctor.sh` (no argument needed: it finds the studio folder from `ASTA_STUDIO_KB` or its own location).
2. Show the result as a short table. For each `FIX`, follow the matching step in the plugins repo's `SETUP.md`, asking before each install or settings change.
3. Auto-update for `asta-studio-ai-plugins` must be ON before moving on.

## Part B. Interview

One topic at a time, at most 3 questions per message. After each topic, write the answers into the page, show the summary, and ask "все правильно?" before the next topic. Commit the KB after the part (or at a pause).

1. **Services** → `KB/studio/services.md`: packages and what each includes (offer the current table to correct), prices (optional; may stay private), care offer after launch.
2. **Client process** → `KB/studio/client-lifecycle.md`: warranty period, payment milestones, typical communication channels and what goes wrong most often.
3. **Taste** → `KB/design/taste.md`: three apps or sites she admires and what exactly in each; one recent design she is proud of and why; what she avoids; preferred type and colour directions (offer examples as options). Offer to turn admired items into entries in `KB/design/references/`.
4. **Projects** → one card per real project in `KB/projects/` from `_template.md`, plus the registry row: client sites, iOS apps, ideas. Repo names, status, links. No client personal data.
5. **iOS** → `KB/platforms/ios/README.md`: Apple Developer account holder, Xcode version (`xcodebuild -version`), apps already started. Architecture decisions wait for the first pilot.
6. **Portfolio** → `KB/studio/portfolio-strategy.md`: where the portfolio lives, whether client work may be shown.
7. **What she knows** → `KB/learning/concepts.md`: show the table, let her correct levels with options (new / familiar / confident), add concepts she names. Explain that this controls how much Claude explains.

## Part C. Personal skills

Anna has skills of her own in claude.ai (for example "Anna design rules", "Figma component architecture", "Install comments harness", "Mobbin research figma") and possibly in `~/.claude/skills/`. They move into the marketplace, never as blind copies.

1. Get the files. `~/.claude/skills/` can be read directly. For claude.ai skills, guide Anna: claude.ai → **Customize** → **Skills** → open the skill → download; save them into one folder and tell Claude its path.
2. Read each skill and split its content:
   - **Facts and preferences** (design rules, naming, taste, component conventions) → KB pages (`design/taste.md`, `design/tokens.md`, `design/patterns/`, `platforms/…`). Skills must not hold facts.
   - **A procedure that fits an existing skill** (e.g. reference research fits `explore`) → a step or a reference file in that skill.
   - **A procedure with its own trigger** (e.g. installing the comments harness, Figma component architecture) → a new skill in the right plugin (`asta-studio-core`, `-web` or `-ios`), written to the rules in the plugins repo's `CONTRIBUTING.md`.
   - **Duplicate or outdated** → drop, after Anna's yes.
3. Show the mapping table (skill → part → destination → why) and agree it with Anna before writing.
4. Write the KB changes and the plugin changes; bump the versions of changed plugins in `plugin.json` and `marketplace.json`; `claude plugin validate .`; save both repos with `asta-studio-core:sync`.
5. After `/reload-plugins` shows the new versions, guide Anna to turn the old personal copies off in claude.ai (Customize → Skills → toggle), so two versions of one skill do not compete.

## Part D. Existing repos

For each repo Anna names. If the audit shows the repo needs a rebuild (structure, architecture, specs), not only moving rules and agents, switch to `asta-studio-core:migrate` for that repo.

1. Clone or open it; read `AGENTS.md`, `CLAUDE.md`, `docs/`, `.claude/agents/`, `.claude/skills/`. Use the `repo-scout` agent for large repos.
2. Sort every piece and show the table before changing anything:

   | Bucket | Goes to | Example |
   |--------|---------|---------|
   | Studio rule or fact | `KB/` page | "Working with Anna", cross-project lessons |
   | Generic procedure or agent | already in the plugins (name the replacement) or `KB/feedback/skill-backlog.md` | `checks-runner`, `pr-shepherd`, `code-reviewer` |
   | Project-specific rule or agent | stays in the project repo | a project's own build agent or module rules |
   | Stale or contradicted | delete after Anna's yes, or an open question | |

3. After Anna agrees: write the KB updates, then open **one pull request** in the project repo that removes copied generic agents, replaces studio rules in its docs with a link to the KB, and adds to its `AGENTS.md`: "Studio rules: ASTA Studio knowledge base. Generic agents come from the `asta-studio-core` plugin." Explain what a pull request is in one sentence if `KB/learning/concepts.md` says `new`.
4. Add the milestone "migrated to the studio workflow" to the project card.

## Part E. Everyday phrases and the first task

Show this cheat sheet and offer to pin it (it is also in the plugins README):

| Скажи | Що станеться |
|-------|--------------|
| «почнімо …» | Claude вибирає, як працювати: швидкий фікс, дослідження чи спека |
| «давай кілька варіантів» | `explore`: варіанти, вибір напрямку, все записано |
| «розпиши спеку» | `spec`: зміна в OpenSpec з критиком |
| «давай робити» | `build`: шматками, зі скріншотами |
| «завершуємо» | `finish`: перевірка, архів, база знань |
| «поясни, чому» | `explain` |
| «збережи» / «синхронізуй все» | `save` / `sync` |
| «новий клієнт» / «нова апка» | `client-kickoff` / `ios-setup` |

Then ask which first real task to take (recommended first): a small change in a current project, the first iOS pilot, or an open item from `KB/decisions/` follow-ups. Start it with `asta-studio-core:start`.

## Finish

Run `asta-studio-core:sync` so everything is saved and pushed, then summarise: what was filled, what is still `Not yet documented` (and when to come back to it), and the first task.

## Done when

- [ ] Doctor shows all `OK`, auto-update on.
- [ ] Interview topics filled or listed as postponed.
- [ ] Personal skills mapped and moved; old copies off.
- [ ] Each migrated repo has an open or merged PR and an updated card.
- [ ] Both studio repos saved and pushed; first task started.
