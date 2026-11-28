# asta-studio-ai-plugins

Claude Code plugin marketplace for ASTA Studio. It holds the "how" of the studio's spec-driven work: skills, agents and the OpenSpec schema. The "what" (rules, design taste, platform defaults, runbooks, project registry) lives in [`asta-studio-knowledge-base`](https://github.com/anna-astakhov/asta-studio-knowledge-base). Skills read the knowledge base instead of holding facts themselves.

## Plugins

| Plugin | For | Skills | Agents |
|--------|-----|--------|--------|
| [`asta-studio-core`](plugins/asta-studio-core/README.md) | Every project | `onboard`, `sync`, `start`, `explore`, `spec`, `build`, `finish`, `explain`, `save`, `kb`, `reflect`, `case-study` | `spec-critic`, `design-critic`, `code-reviewer`, `repo-scout`, `checks-runner`, `pr-shepherd`, `docs-sync`, `test-writer` |
| [`asta-studio-web`](plugins/asta-studio-web/README.md) | Client websites (the web kit) | `client-kickoff`, `client-change`, `launch-check`, `handoff`, `promote-to-kit` | `visual-checker` |
| [`asta-studio-ios`](plugins/asta-studio-ios/README.md) | iOS apps | `ios-setup`, `ios-preview`, `ios-release` | — |

Skills are called as `/asta-studio-core:spec` and so on, but you rarely need to type them: describe what you want in Ukrainian or English and the matching skill starts. If unsure where to begin, say "почнімо" / "let's start": `asta-studio-core:start` picks the right lane. To save everything and get the latest skills, say "синхронізуй все": `asta-studio-core:sync`.

## Setup (Anna, once, about 20 minutes, together with Claude)

Claude does the setup with you, step by step, and asks before installing anything.

1. Open the Claude desktop app → **Code** → choose any folder on your Mac (for example your home folder). Terminal works too: run `claude`.
2. Paste this message and send it:

   ```text
   Привіт! Налаштуй мені студійний воркфлоу ASTA Studio, крок за кроком і українською.
   1) Перевір, чи є git, gh і node; чого немає — спершу запитай мене, потім встанови.
   2) Допоможи мені увійти в GitHub через `gh auth login --web` і виконай `gh auth setup-git`.
   3) Склонуй приватний репозиторій: `gh repo clone anna-astakhov/asta-studio-ai-plugins ~/Developer/asta-studio/asta-studio-ai-plugins`.
   4) Прочитай у ньому файл SETUP.md і виконай усі кроки звідти разом зі мною.
   ```

3. Answer Claude's questions. At the end it asks you to open a new session in the knowledge base folder and say `давай онбординг`.

`SETUP.md` has the same steps for reading or for doing by hand. The check at any time: `bash ~/Developer/asta-studio/asta-studio-ai-plugins/scripts/doctor.sh`.

### Auto-update

Auto-update for this marketplace must stay on: it is how new skill versions reach you. Setup turns it on with `scripts/enable-autoupdate.py`; `sync` and `doctor.sh` check it every time. When Claude Code says "Plugins changed", type `/reload-plugins`.

### Cloud sessions

Plugins work fully in local sessions (desktop app **Code** with a folder on your Mac, terminal, IDE). A cloud session (claude.ai/code) does not add a marketplace from a repository's settings, so use local sessions for studio work. Details in [`CONTRIBUTING.md`](CONTRIBUTING.md#cloud-sessions).

## Maintain

[`CONTRIBUTING.md`](CONTRIBUTING.md): how to change a skill, bump versions, validate and release. In everyday work `asta-studio-core:reflect` and `asta-studio-core:sync` do this for you.

## Scripts

| Script | Does |
|--------|------|
| `scripts/doctor.sh` | Read-only check of tools, GitHub sign-in, studio repos, marketplace, auto-update and plugin versions |
| `scripts/enable-autoupdate.py` | Turns on auto-update for this marketplace in `~/.claude/settings.json` (safe to run again) |
