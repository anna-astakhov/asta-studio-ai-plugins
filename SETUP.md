# SETUP.md — instructions for Claude

These steps are written for Claude to carry out on Anna's Mac, together with her. Anna starts it by pasting the setup prompt from `README.md` into Claude Code. Each step is interactive: explain, ask, do, confirm.

## How to run this

- Talk to Anna in Ukrainian (or English if she writes in English). Never Russian.
- One step at a time. Before each step, say in one or two sentences what it does and why. After it, show the result in one line.
- Use the question tool (AskUserQuestion) whenever Anna has to choose or confirm, with a recommended option first. Ask before installing anything or changing a settings file.
- Anna does the steps that need her accounts (browser sign-in, passwords). Never ask her to paste a password or token into the chat.
- If a step fails twice, stop, explain what happened, and ask how to continue.
- Keep a short checklist in the chat and tick it as you go:
  `[ ] tools  [ ] GitHub  [ ] repos  [ ] plugins  [ ] auto-update  [ ] check  [ ] onboarding`

## Step 1. Tools

Run, one by one: `git --version`, `node --version`, `gh --version`, `openspec --version`, `python3 --version`, `xcodebuild -version`.

Show a small table: tool, found or missing, what it is for (one line each: git saves versions of files; Node runs OpenSpec; gh talks to GitHub; OpenSpec keeps specs; Xcode builds iOS apps).

For each missing tool, ask, then install:

| Missing | Install (ask first) |
|---------|---------------------|
| git | `xcode-select --install` (a macOS dialog opens; Anna clicks Install) |
| Homebrew (needed for the next two) | Show Anna the one-line command from brew.sh and let her paste it into Terminal herself: it asks for her Mac password |
| gh | `brew install gh` |
| node 22+ | `brew install node@22` and follow brew's note to put it on PATH, or the LTS installer from nodejs.org |
| openspec | `npm install -g @fission-ai/openspec@latest` |
| Xcode | Mac App Store (only needed for iOS work; can be later) |

## Step 2. GitHub sign-in

1. `gh auth status`. If already signed in as `anna-astakhov`, skip to 3.
2. Otherwise tell Anna a browser window will open; run `gh auth login --hostname github.com --git-protocol https --web`. Show her the one-time code from the output; she confirms in the browser.
3. `gh auth setup-git` so git and Claude Code can read the private studio repos. Explain: this lets plugin updates download by themselves.
4. Git identity: `git config --global user.name` and `git config --global user.email`. If either is empty, ask Anna which email to use (the GitHub account's email, or its `…@users.noreply.github.com` address to keep it private), then set `user.name "Anna Astakhova"` and that email. Explain: every commit records this name and email; without it git uses the Mac's host name.

## Step 3. Studio repositories

1. Ask where to keep them; recommend `~/Developer/asta-studio`.
2. Clone both (skip one that already exists; then `git -C <repo> pull` instead):
   ```bash
   mkdir -p ~/Developer/asta-studio && cd ~/Developer/asta-studio
   gh repo clone anna-astakhov/asta-studio-knowledge-base
   gh repo clone anna-astakhov/asta-studio-ai-plugins
   ```
3. If she chose another folder, add `"env": {"ASTA_STUDIO_KB": "<path to the knowledge base>"}` to `~/.claude/settings.json` (show the change, ask, then write; keep everything else in the file).

## Step 4. Plugins

Explain: a plugin is a package of skills; the marketplace is the shop they come from; installing them once makes them available in every project.

```bash
claude plugin marketplace add anna-astakhov/asta-studio-ai-plugins
claude plugin install asta-studio-core@asta-studio-ai-plugins
claude plugin install asta-studio-web@asta-studio-ai-plugins
claude plugin install asta-studio-ios@asta-studio-ai-plugins
```

If the `claude` command is not available in this shell, tell Anna to type these in the Claude Code chat instead, one per line: `/plugin marketplace add anna-astakhov/asta-studio-ai-plugins`, then `/plugin install asta-studio-core@asta-studio-ai-plugins` and the same for `-web` and `-ios`.

## Step 5. Auto-update (required)

```bash
python3 ~/Developer/asta-studio/asta-studio-ai-plugins/scripts/enable-autoupdate.py
```

Explain: from now on, new versions of the studio skills arrive by themselves in the background; when Claude Code says "Plugins changed", typing `/reload-plugins` turns them on.

If python3 is missing: Anna opens `/plugin` → **Marketplaces** → `asta-studio-ai-plugins` → **Enable auto-update**.

## Step 6. Check

```bash
bash ~/Developer/asta-studio/asta-studio-ai-plugins/scripts/doctor.sh
```

Every line must be `OK` or `INFO`. For each `FIX`, do what it says (ask first), then run the check again. Show Anna the final result.

## Step 7. Hand over to onboarding

1. Tell Anna to start a new Claude Code session with the folder `~/Developer/asta-studio/asta-studio-knowledge-base` (desktop app: **Code** → choose folder; terminal: `cd` there and run `claude`). A new session is needed so the plugins load.
2. In that session she types: `давай онбординг` (or `/asta-studio-core:onboard`).
3. Close with a short summary: what was installed, where the repos are, and that `синхронізуй все` (the `asta-studio-core:sync` skill) keeps everything saved and up to date from now on.
