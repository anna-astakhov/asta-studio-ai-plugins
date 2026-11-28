# asta-studio-ai-plugins

[![plugin versions](https://github.com/anna-astakhov/asta-studio-ai-plugins/actions/workflows/plugin-versions.yml/badge.svg)](https://github.com/anna-astakhov/asta-studio-ai-plugins/actions/workflows/plugin-versions.yml)

Claude Code plugin marketplace for ASTA Studio: skills, agents and the OpenSpec schema for spec-driven design and development of client websites and iOS apps.

This repository holds the **how** (procedures). The **what** (studio rules, design taste, platform defaults, runbooks, project registry) lives in [`asta-studio-knowledge-base`](https://github.com/anna-astakhov/asta-studio-knowledge-base). Skills never copy facts; they read the relevant knowledge base page at run time.

## Contents

- [Plugins](#plugins)
- [Requirements](#requirements)
- [Installation](#installation)
- [Configuration](#configuration)
- [Updates](#updates)
- [Usage](#usage)
- [Troubleshooting](#troubleshooting)
- [Uninstall](#uninstall)
- [Repository layout](#repository-layout)

## Plugins

| Plugin | Scope | Skills | Agents |
|--------|-------|--------|--------|
| [`asta-studio-core`](plugins/asta-studio-core/README.md) | Every project | `onboard`, `sync`, `start`, `explore`, `spec`, `build`, `finish`, `explain`, `save`, `kb`, `reflect`, `case-study`, `design-audit`, `figma-components` | `spec-critic`, `design-critic`, `code-reviewer`, `repo-scout`, `checks-runner`, `pr-shepherd`, `docs-sync`, `test-writer` |
| [`asta-studio-web`](plugins/asta-studio-web/README.md) | Client websites | `client-kickoff`, `client-change`, `launch-check`, `handoff`, `comments-harness` | `visual-checker` |
| [`asta-studio-ios`](plugins/asta-studio-ios/README.md) | iOS apps | `ios-setup`, `ios-preview`, `ios-release` | — |

`asta-studio-core` also ships a `SessionStart` hook that refreshes the knowledge base and adds the studio context to every session (see [Updates](#updates)).

## Requirements

| Requirement | Version | Needed for |
|-------------|---------|------------|
| macOS | current | All workflows |
| [Claude Code](https://code.claude.com/docs) | current (desktop app **Code** tab, CLI or IDE extension) | Running the plugins |
| git | 2.40+ | Studio and project repositories |
| [GitHub CLI](https://cli.github.com) (`gh`) | 2.40+, signed in with access to both private studio repos | Cloning, background plugin updates, pull requests |
| Node.js | 22+ | OpenSpec CLI |
| [OpenSpec](https://github.com/Fission-AI/OpenSpec) | 1.0+ (`npm install -g @fission-ai/openspec@latest`) | Spec-driven changes |
| Python | 3.9+ | Helper scripts |
| Xcode | 26+ | iOS workflow only |

Local sessions only: cloud sessions on claude.ai/code do not install marketplaces from settings. See [`CONTRIBUTING.md`](CONTRIBUTING.md#cloud-sessions).

## Installation

Commands assume the default studio folder `~/Developer/asta-studio`. To use another folder, see [Configuration](#configuration).

### 1. Authenticate with GitHub

```bash
gh auth login --hostname github.com --git-protocol https --web
```

```bash
gh auth setup-git
```

`setup-git` registers `gh` as git's credential helper. Claude Code's background plugin updates use it to read the private marketplace without prompting.

### 2. Set the git identity

```bash
git config --global user.name "Anna Astakhova"
```

```bash
git config --global user.email "<email of the GitHub account>"
```

Without it, git derives an address from the Mac's host name and writes it into every commit.

### 3. Clone the studio repositories

```bash
mkdir -p ~/Developer/asta-studio && cd ~/Developer/asta-studio
```

```bash
gh repo clone anna-astakhov/asta-studio-knowledge-base
```

```bash
gh repo clone anna-astakhov/asta-studio-ai-plugins
```

### 4. Install the plugins

```bash
claude plugin marketplace add anna-astakhov/asta-studio-ai-plugins
```

```bash
claude plugin install asta-studio-core@asta-studio-ai-plugins
```

```bash
claude plugin install asta-studio-web@asta-studio-ai-plugins
```

```bash
claude plugin install asta-studio-ios@asta-studio-ai-plugins
```

The same commands work inside a Claude Code session with a leading slash, for example `/plugin install asta-studio-core@asta-studio-ai-plugins`.

### 5. Enable auto-update

```bash
python3 ~/Developer/asta-studio/asta-studio-ai-plugins/scripts/enable-autoupdate.py
```

Third-party marketplaces have auto-update off by default. The script turns it on for this marketplace in `~/.claude/settings.json` and is safe to run again. Alternative: `/plugin` → **Marketplaces** → `asta-studio-ai-plugins` → **Enable auto-update**.

### 6. Verify

```bash
bash ~/Developer/asta-studio/asta-studio-ai-plugins/scripts/doctor.sh
```

Every line must read `OK` or `INFO`. Each `FIX` line says what to do.

### 7. First session

Start a new Claude Code session in the knowledge base folder and run `/asta-studio-core:onboard` (or say "давай онбординг"). Onboarding fills the knowledge base and moves existing personal skills and project rules into the studio structure.

### Guided installation

Claude can perform steps 1–7 interactively, explaining each one and asking before it installs anything. In a Claude Code session opened in any folder, send:

```text
Set up the ASTA Studio workflow on this Mac. Clone anna-astakhov/asta-studio-ai-plugins with gh into ~/Developer/asta-studio, then follow its SETUP.md step by step. Ask before installing anything or changing settings. Talk to me in Ukrainian.
```

[`SETUP.md`](SETUP.md) is the runbook Claude follows.

## Configuration

| Setting | Where | Default | Purpose |
|---------|-------|---------|---------|
| `ASTA_STUDIO_KB` | `env` in `~/.claude/settings.json` | `~/Developer/asta-studio/asta-studio-knowledge-base` | Path to the knowledge base clone when it is not in the default folder. The studio folder is its parent. |
| `autoUpdate` | `extraKnownMarketplaces.asta-studio-ai-plugins` in `~/.claude/settings.json` | off | Must be `true`; set by `enable-autoupdate.py`. |

Example for a non-default location:

```json
{
  "env": {
    "ASTA_STUDIO_KB": "/Users/<user>/Documents/Projects/asta-studio-knowledge-base"
  }
}
```

## Updates

| What | How it updates | When it takes effect |
|------|----------------|----------------------|
| Plugins (skills, agents, hook) | Claude Code refreshes the marketplace in the background, up to ten minutes after the first message of a session, and installs plugins whose **version** changed | After `/reload-plugins` or in the next session |
| Knowledge base | The `SessionStart` hook fast-forwards the local clone from GitHub (only a clean `main`, at most 5 seconds, never touches local work) | Immediately, in the session that starts |

Together this means every new session runs the latest released skills against the latest knowledge base. The session context shows the knowledge base version it loaded, and says so when it could not refresh (offline, unsaved changes, another branch).

To update everything on demand, say "синхронізуй все" (`asta-studio-core:sync`), or run:

```bash
claude plugin marketplace update asta-studio-ai-plugins
```

```bash
claude plugin update asta-studio-core@asta-studio-ai-plugins
```

Plugin changes reach installed copies only with a version bump. See [`CONTRIBUTING.md`](CONTRIBUTING.md#releasing-a-change); the `plugin versions` workflow fails any push that forgets it.

## Usage

Skills start from a plain request in Ukrainian or English; typing `/asta-studio-core:<skill>` is rarely needed.

| Say | Skill |
|-----|-------|
| "почнімо" / "let's start" | `asta-studio-core:start` picks the work lane |
| "давай кілька варіантів" | `asta-studio-core:explore` |
| "розпиши" / "spec" | `asta-studio-core:spec` |
| "синхронізуй все" | `asta-studio-core:sync` saves all work and updates plugins and the knowledge base |
| "онови базу знань" | `asta-studio-core:kb` |

## Troubleshooting

| Symptom | Cause and fix |
|---------|---------------|
| Skills do not appear after install | Run `/reload-plugins` or start a new session. |
| A pushed change does not reach the Mac | The plugin version was not bumped, or background update could not authenticate. Bump the version; run `gh auth setup-git`; then `claude plugin marketplace update asta-studio-ai-plugins`. |
| Session says the knowledge base could not be refreshed | Offline, unsaved changes, or not on `main`. Say "синхронізуй все". |
| Session says the knowledge base was not found | Clone it (step 3) or set `ASTA_STUDIO_KB`. |
| `claude: command not found` in Terminal | Use the `/plugin …` commands inside a Claude Code session instead. |
| Anything else | `bash scripts/doctor.sh` lists what is wrong and how to fix it. |

## Uninstall

```bash
claude plugin uninstall asta-studio-core@asta-studio-ai-plugins
```

Repeat for `asta-studio-web` and `asta-studio-ios`, then remove the marketplace:

```bash
claude plugin marketplace remove asta-studio-ai-plugins
```

The cloned repositories and the `ASTA_STUDIO_KB` setting are left in place; delete them by hand if needed.

## Repository layout

```
.claude-plugin/marketplace.json     marketplace catalog with plugin versions
plugins/<plugin>/                   plugin manifests, skills, agents, hooks
scripts/doctor.sh                   read-only health check of tools, repos, plugins and auto-update
scripts/enable-autoupdate.py        turns on auto-update for this marketplace
scripts/check-versions.py           fails when a plugin changed without a version bump
.github/workflows/                  CI: plugin version check
SETUP.md                            installation runbook for Claude
CONTRIBUTING.md                     how to change and release a plugin
```

## Contributing

See [`CONTRIBUTING.md`](CONTRIBUTING.md). In everyday work `asta-studio-core:reflect` and `asta-studio-core:sync` handle edits, version bumps and releases.
