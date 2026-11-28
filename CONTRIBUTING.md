# Contributing

How to change the plugins safely. Claude does these steps when asked ("update the spec skill so it …"); this page is the reference.

## Layout

```
.claude-plugin/marketplace.json        catalog: one entry per plugin, with version
plugins/<plugin>/
  .claude-plugin/plugin.json           manifest: name, version, description
  README.md                            what the plugin does
  skills/<skill>/SKILL.md              skills (folder may hold extra files the skill reads)
  agents/<agent>.md                    subagents
  hooks/hooks.json                     hooks (core only)
```

## Rules for skills

- **Facts go to the knowledge base, procedures go here.** A skill names the KB page to read ("read `runbooks/ios-testflight-release.md`"); it never copies the facts.
- English only. Skills reply to Anna in her language (Ukrainian or English), never Russian.
- Each skill: a `description` that says when to use it (this is what triggers it), then short numbered steps, then "Done when".
- Keep `SKILL.md` under ~150 lines; move long reference material into a file next to it.
- Agents that only check things are read-only. Agents run on `model: sonnet` unless there is a reason.

## Releasing a change

1. Edit the skill or agent.
2. Bump the version in **both** `plugins/<plugin>/.claude-plugin/plugin.json` and the plugin's entry in `.claude-plugin/marketplace.json` (patch for wording, minor for new skills, major for removed or renamed skills). Without a bump, installed copies do not update.
3. Validate from the repo root: `claude plugin validate .` and `python3 scripts/check-versions.py`. The second fails if a plugin changed without a version bump or if `plugin.json` and `marketplace.json` disagree; the `plugin versions` GitHub workflow runs it on every push and pull request.
4. Commit with a Conventional Commit (`feat(core): add case-study skill`) and push.
5. On Anna's machine, auto-update fetches it; `/reload-plugins` activates it.

## Trying a change before releasing

```bash
claude --plugin-dir ./plugins/asta-studio-core
```

loads the local folder for one session, overriding the installed copy.

## Cloud sessions

A cloud session (claude.ai/code) never shows the workspace trust dialog, so it does not add marketplaces listed in a repository's `.claude/settings.json`. Local sessions (desktop app Code tab with a local folder, terminal, IDE) are the supported way to use these plugins. If cloud sessions become important, options to evaluate: adding the plugins to Anna's claude.ai account (they then sync into Claude Code as `<name>@synced`), or a cloud environment setup script that runs `claude plugin marketplace add` and `claude plugin install`.

## Ideas

New skill ideas are collected in the knowledge base: `feedback/skill-backlog.md`.
