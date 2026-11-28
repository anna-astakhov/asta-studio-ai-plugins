# asta-studio-web

Client website workflow. Each site is its own repo built with the studio defaults (Astro, Cloudflare, OpenSpec) from the knowledge base page `platforms/web/README.md`. Install together with `asta-studio-core`.

## Install

```
/plugin marketplace add anna-astakhov/asta-studio-ai-plugins
/plugin install asta-studio-web@asta-studio-ai-plugins
```

See the [marketplace README](../../README.md) for the full setup.

The former web kit `template-site-builder` is retired (KB ADR 0002) and archived as a reference to borrow code from. These skills never repeat KB facts.

## Skills

| Skill | Use when |
|-------|----------|
| `client-kickoff` | A new client: lead → brief → new repo with the web defaults |
| `client-change` | The client wants something changed after a stage was approved |
| `launch-check` | Before and right after a site goes live |
| `handoff` | Closing a project: accounts, written handoff note, records |
| `comments-harness` | Install click-to-fix visual comments in a project, or fix a broken install |

## Agents

| Agent | Does |
|-------|------|
| `visual-checker` | Screenshots at 1440 / 768 / 390 px and a list of layout problems |
