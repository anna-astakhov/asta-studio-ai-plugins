#!/usr/bin/env bash
# ASTA Studio doctor: read-only report of the setup on this Mac.
# Prints one line per check: OK, FIX (needs action) or INFO. Changes nothing
# except running `git fetch` in the studio repos to compare with GitHub.
#
# Usage: bash doctor.sh [studio-folder]
# Default studio folder: the parent of $ASTA_STUDIO_KB if set, otherwise the
# folder that holds this plugins repo clone.

if [ -n "${1:-}" ]; then
  studio="$1"
elif [ -n "${ASTA_STUDIO_KB:-}" ]; then
  studio="$(dirname "$ASTA_STUDIO_KB")"
else
  studio="$(cd "$(dirname "$0")/../.." && pwd)"
fi
kb="${ASTA_STUDIO_KB:-$studio/asta-studio-knowledge-base}"
plugins_repo="$studio/asta-studio-ai-plugins"
market="asta-studio-ai-plugins"

ok()   { echo "OK    $*"; }
fix()  { echo "FIX   $*"; }
info() { echo "INFO  $*"; }

echo "== Tools"
command -v git >/dev/null && ok "git $(git --version | awk '{print $3}')" || fix "git missing: run xcode-select --install"
if command -v node >/dev/null; then
  v="$(node --version)"; case "$v" in v22.*|v23.*|v24.*|v25.*|v26.*) ok "node $v";; *) fix "node $v: OpenSpec needs 22 or newer";; esac
else fix "node missing: install Node 22 LTS (brew install node@22, or the installer from nodejs.org)"; fi
command -v gh >/dev/null && ok "gh $(gh --version | head -1 | awk '{print $3}')" || fix "gh missing: brew install gh (or cli.github.com)"
if command -v gh >/dev/null; then
  gh auth status >/dev/null 2>&1 && ok "GitHub signed in" || fix "GitHub not signed in: gh auth login --web, then gh auth setup-git"
fi
command -v openspec >/dev/null && ok "openspec $(openspec --version 2>/dev/null)" || fix "openspec missing: npm install -g @fission-ai/openspec@latest"
command -v claude >/dev/null && ok "claude CLI $(claude --version 2>/dev/null | awk '{print $1}')" || info "claude CLI not on PATH (fine if you only use the desktop app; plugin commands then go through /plugin)"
command -v python3 >/dev/null && ok "python3" || info "python3 missing (needed only for the auto-update helper)"
command -v xcodebuild >/dev/null && ok "Xcode $(xcodebuild -version 2>/dev/null | head -1 | awk '{print $2}')" || info "Xcode not found (needed for iOS work only)"

echo "== Studio repositories"
for repo in "$kb" "$plugins_repo"; do
  name="$(basename "$repo")"
  if [ ! -d "$repo/.git" ]; then fix "$name not cloned at $repo"; continue; fi
  git -C "$repo" fetch --quiet 2>/dev/null || info "$name: could not reach GitHub to compare"
  branch="$(git -C "$repo" symbolic-ref --short -q HEAD || echo detached)"
  dirty="$(git -C "$repo" status --porcelain | wc -l | tr -d ' ')"
  ahead="$(git -C "$repo" rev-list --count '@{u}..HEAD' 2>/dev/null || echo '?')"
  behind="$(git -C "$repo" rev-list --count 'HEAD..@{u}' 2>/dev/null || echo '?')"
  if [ "$dirty" = "0" ] && [ "$ahead" = "0" ] && [ "$behind" = "0" ]; then
    ok "$name on $branch, in sync with GitHub"
  else
    fix "$name on $branch: $dirty unsaved file(s), $ahead commit(s) not pushed, $behind commit(s) to pull"
  fi
done

echo "== Plugins"
settings="$HOME/.claude/settings.json"
if command -v python3 >/dev/null && [ -f "$settings" ]; then
  python3 - "$settings" "$market" <<'PY'
import json, sys
path, market = sys.argv[1], sys.argv[2]
try:
    s = json.load(open(path))
except Exception as e:
    print(f"FIX   {path} is not valid JSON: {e}"); sys.exit()
m = s.get("extraKnownMarketplaces", {}).get(market)
if not m:
    print(f"FIX   marketplace {market} not registered: claude plugin marketplace add anna-astakhov/{market}")
elif m.get("autoUpdate") is True:
    print(f"OK    marketplace {market} registered, auto-update ON")
else:
    print(f"FIX   auto-update OFF for {market}: python3 scripts/enable-autoupdate.py")
enabled = s.get("enabledPlugins", {})
for p in ("asta-studio-core", "asta-studio-web", "asta-studio-ios"):
    key = f"{p}@{market}"
    print(f"OK    {p} enabled" if enabled.get(key) else f"FIX   {p} not installed or disabled: claude plugin install {key}")
PY
else
  info "cannot read $settings (missing file or no python3): check /plugin → Marketplaces in Claude Code"
fi
if command -v claude >/dev/null && [ -f "$plugins_repo/.claude-plugin/marketplace.json" ] && command -v python3 >/dev/null; then
  claude plugin list --json 2>/dev/null | python3 -c '
import json, sys
installed = {p["id"].split("@")[0]: p.get("version") for p in json.load(sys.stdin) if p["id"].endswith("@asta-studio-ai-plugins")}
latest = {p["name"]: p.get("version") for p in json.load(open(sys.argv[1]))["plugins"]}
for name, v in latest.items():
    have = installed.get(name)
    if have is None: continue
    print(f"OK    {name} {have} (latest {v})" if have == v else f"FIX   {name} {have} installed, {v} available: claude plugin update {name}@asta-studio-ai-plugins")
' "$plugins_repo/.claude-plugin/marketplace.json" 2>/dev/null || true
fi

echo "== Knowledge base path"
if [ -f "$kb/AGENTS.md" ]; then ok "knowledge base at $kb"; else fix "knowledge base not found at $kb (set ASTA_STUDIO_KB or clone it there)"; fi
