# asta-studio-core

The studio workflow for every project, web or iOS.

## Install

```
/plugin marketplace add anna-astakhov/asta-studio-ai-plugins
/plugin install asta-studio-core@asta-studio-ai-plugins
```

See the [marketplace README](../../README.md) for the full setup.

## Skills

| Skill | Use when |
|-------|----------|
| `onboard` | Interactive onboarding: setup check, interview, moving personal skills and repos into the studio |
| `migrate` | Rebuild an existing repo onto the studio structure: audit, decisions, baseline specs, one migration branch, merge |
| `sync` | Save and push everything, pull the latest, keep plugin auto-update on and plugins current |
| `start` | Not sure where to begin; picks the work lane |
| `explore` | No clear picture yet; several versions; sorting references; Mobbin research |
| `spec` | New behaviour or screen: writes an OpenSpec change with the `asta-studio` schema |
| `build` | Implements an approved change in visible slices |
| `finish` | Verifies, archives the change, updates the KB, offers a reflection |
| `explain` | "Why?" / "Explain": deep explanation, recorded in `learning/` |
| `save` | Save work to git and GitHub, with a one-line explanation |
| `kb` | Read, update or audit the studio knowledge base |
| `reflect` | After a milestone: what to improve in skills or the KB |
| `case-study` | Draft a portfolio case study from the project's history |
| `design-audit` | Check a Figma mockup or built UI against `KB/design/rules.md`; auto-fix or report |
| `figma-components` | Build or audit Figma components: properties, variants, slots, icon sets |

## Agents (Sonnet)

| Agent | Does |
|-------|------|
| `spec-critic` | Reviews a change before building: gaps, contradictions, untestable scenarios, overengineering |
| `design-critic` | Reviews screenshots against the direction, tokens, HIG or web rules, accessibility |
| `code-reviewer` | Independent review of a diff against the repo's `AGENTS.md` and studio principles |
| `repo-scout` | Finds code, summarises modules, reports live repo state |
| `checks-runner` | Runs the repo's required checks and reports failures |
| `pr-shepherd` | Opens or updates a PR, waits for CI, merges when told and green |
| `docs-sync` | Brings docs in line with a change |
| `test-writer` | Writes tests for a described change |

## Other parts

- `hooks/`: a SessionStart hook that fast-forwards the knowledge base clone from GitHub (only a clean `main`, at most 5 s, never touches local work), then adds a five-line studio reminder with the knowledge base path and version.
- `skills/spec/schema/asta-studio/`: the OpenSpec schema (proposal → direction → specs → design → tasks), copied into a project on first use.
