# asta-studio-web

Client website workflow around the web kit [`template-site-builder`](https://github.com/anna-astakhov/template-site-builder). Install together with `asta-studio-core`.

## Install

```
/plugin marketplace add anna-astakhov/asta-studio-ai-plugins
/plugin install asta-studio-web@asta-studio-ai-plugins
```

See the [marketplace README](../../README.md) for the full setup.

The kit's own docs (`AGENTS.md`, `docs/status.md`, `docs/new-project.md`, `docs/adr/`) are the source of truth for how the kit works. These skills add the studio steps around it and never repeat kit facts.

## Skills

| Skill | Use when |
|-------|----------|
| `client-kickoff` | A new client: lead → brief and setup → repo from the kit |
| `client-change` | The client wants something changed after a stage was approved |
| `launch-check` | Before and right after a site goes live |
| `handoff` | Closing a project: accounts, written handoff note, records |
| `promote-to-kit` | A fix or a variant from a client project should go back into the kit |
| `comments-harness` | Install click-to-fix visual comments in a project, or fix a broken install |

## Agents

| Agent | Does |
|-------|------|
| `visual-checker` | Screenshots at 1440 / 768 / 390 px and a list of layout problems |
