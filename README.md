# asta-studio-ai-plugins

[![plugin versions](https://github.com/anna-astakhov/asta-studio-ai-plugins/actions/workflows/plugin-versions.yml/badge.svg)](https://github.com/anna-astakhov/asta-studio-ai-plugins/actions/workflows/plugin-versions.yml)

Claude Code plugin marketplace for ASTA Studio. It packages the studio's spec-driven development (SDD) workflow for client websites and iOS apps: exploration, OpenSpec changes, building in reviewable slices, design and code critics, release, and upkeep of the studio knowledge base.

Owner: Anna Astakhova. Private repository.

The plugins hold procedures only. Facts (rules, design standards, platform defaults, runbooks, project registry) live in [`asta-studio-knowledge-base`](https://github.com/anna-astakhov/asta-studio-knowledge-base), which skills read at run time and which `asta-studio-core` refreshes at the start of every session. A released skill therefore always works against the current knowledge base.

## Install

Prerequisites: Claude Code, `gh` signed in with access to both private studio repositories (`gh auth setup-git` done), Node.js 22+ with the OpenSpec CLI, and Xcode for the iOS plugin.

```bash
claude plugin marketplace add anna-astakhov/asta-studio-ai-plugins
claude plugin install asta-studio-core@asta-studio-ai-plugins
claude plugin install asta-studio-web@asta-studio-ai-plugins   # client websites
claude plugin install asta-studio-ios@asta-studio-ai-plugins   # iOS apps
```

Then:

- **Knowledge base.** Clone `asta-studio-knowledge-base` next to this repository in `~/Developer/asta-studio/`, or set `ASTA_STUDIO_KB` in the `env` block of `~/.claude/settings.json` to its path.
- **Auto-update.** Turn it on with `python3 scripts/enable-autoupdate.py`; third-party marketplaces have it off by default. New versions install in the background and load after `/reload-plugins` or in the next session.
- **Verify.** `bash scripts/doctor.sh` checks tools, sign-in, repositories, plugin versions and auto-update.
- **First run.** Open a session in the knowledge base folder and run `/asta-studio-core:onboard`.

For a guided, interactive setup on a new Mac, ask Claude Code to follow [`SETUP.md`](SETUP.md).

Plugins load in local sessions (desktop app, CLI, IDE). Cloud sessions on claude.ai/code do not install marketplaces from settings; see [`CONTRIBUTING.md`](CONTRIBUTING.md#cloud-sessions).

## Skills

Skills trigger from a plain request in Ukrainian or English; the explicit form is `/asta-studio-<plugin>:<skill>`. If unsure where to begin, say "почнімо": `start` picks the work lane. "синхронізуй все" runs `sync`.

### `asta-studio-core`: every project

| Skill | Use |
|-------|-----|
| `start` | Pick the lightest work lane: quick fix, explore, change or client stage |
| `explore` | Diverge and converge on a UI or product idea before code; record a direction |
| `spec` | Write an OpenSpec change with the `asta-studio` schema: proposal → direction → specs → design → tasks |
| `build` | Implement an agreed change task group by task group, with a visible result after each |
| `finish` | Verify, review, archive the change, update the knowledge base |
| `design-audit` | Check a Figma mockup or built UI against the design rules; auto-fix what the rules allow |
| `figma-components` | Build or audit Figma components: properties, variants, slots, icon sets |
| `save` | Commit and push safely, with a one-line explanation |
| `sync` | Save all work, pull the knowledge base and plugins, keep plugins current |
| `kb` | Read, update or audit the knowledge base |
| `explain` | Explain a concept in depth and record it in the learning log |
| `reflect` | After a milestone, propose improvements to skills or the knowledge base |
| `case-study` | Draft a case study in the project repo from its recorded history |
| `onboard` | Set up the workflow and move existing skills, rules and repositories into it |

Agents: `spec-critic`, `design-critic`, `code-reviewer`, `repo-scout`, `checks-runner`, `pr-shepherd`, `docs-sync`, `test-writer`.

### `asta-studio-web`: client websites

| Skill | Use |
|-------|-----|
| `client-kickoff` | New client: lead → brief → repository with the studio web defaults |
| `client-change` | A change requested after a stage was approved |
| `launch-check` | Before and right after a site goes live |
| `handoff` | Close a project: accounts, handoff note, records |
| `comments-harness` | Install or repair click-to-fix visual comments in a project |

Agent: `visual-checker` (screenshots at 1440, 768 and 390 px with a list of layout problems).

### `asta-studio-ios`: iOS apps

| Skill | Use |
|-------|-----|
| `ios-setup` | New app: idea → Xcode project → studio docs, OpenSpec, GitHub, project card |
| `ios-preview` | Build, run in the simulator, screenshots in light, dark and the largest text size |
| `ios-release` | TestFlight upload, App Store submission, handling a rejection |

## Layout

```
.
├── .claude-plugin/marketplace.json   marketplace catalog with plugin versions
├── plugins/
│   ├── asta-studio-core/             skills, agents, SessionStart hook, OpenSpec schema
│   ├── asta-studio-web/              skills, agents
│   └── asta-studio-ios/              skills
├── scripts/
│   ├── doctor.sh                     read-only health check
│   ├── enable-autoupdate.py          turns on auto-update for this marketplace
│   └── check-versions.py             fails when a plugin changed without a version bump
├── .github/workflows/                CI: plugin version check
├── SETUP.md                          guided installation runbook for Claude
└── CONTRIBUTING.md                   how to change and release a plugin
```

Each plugin has its own `README.md`, and each skill lives in `skills/<name>/SKILL.md` with any reference files next to it.

## Rules in one breath

Procedures live here and facts live in the knowledge base, so a skill names the page to read and never copies it. Skills and agents are written in English and reply in Anna's language, Ukrainian or English, never Russian. Every change under `plugins/` bumps the plugin's semantic version in both `plugin.json` and `marketplace.json`, otherwise installed copies never update; `check-versions.py` and CI enforce it. Commits follow Conventional Commits, `claude plugin validate .` passes before every push, and `main` is never force-pushed. Details: [`CONTRIBUTING.md`](CONTRIBUTING.md).
