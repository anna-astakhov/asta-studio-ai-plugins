#!/usr/bin/env bash
# ASTA Studio session context. Prints a short reminder that Claude Code adds to the session.
# Keep it short: it is paid for in every session.
#
# It also keeps the studio knowledge base current: skills read the KB from its local clone,
# so a fast-forward pull here means every session starts from the latest KB on GitHub.

KB_REPO="anna-astakhov/asta-studio-knowledge-base"
PULL_WAIT_TENTHS=50   # wait at most 5 s for the pull; the hook itself times out at 10 s

kb=""
for candidate in \
  "${ASTA_STUDIO_KB:-}" \
  "$HOME/Developer/asta-studio/asta-studio-knowledge-base" \
  "$HOME/Developer/asta-studio-knowledge-base" \
  "$HOME/Documents/Projects/asta-studio/asta-studio-knowledge-base" \
  "$HOME/Documents/Projects/asta-studio-knowledge-base" \
  "$HOME/Projects/asta-studio/asta-studio-knowledge-base" \
  "$HOME/asta-studio-knowledge-base"; do
  if [ -n "$candidate" ] && [ -f "$candidate/AGENTS.md" ]; then
    kb="$candidate"
    break
  fi
done

hints=""

# Refresh the KB: only a clean `main` that can fast-forward. Never touches local work.
refresh="skipped"
if [ -n "$kb" ] && command -v git >/dev/null; then
  branch="$(git -C "$kb" symbolic-ref --short -q HEAD 2>/dev/null)"
  if [ -n "$(git -C "$kb" status --porcelain 2>/dev/null | head -1)" ]; then
    hints="$hints unsaved changes in the knowledge base (not refreshed);"
  elif [ "$branch" != "main" ]; then
    hints="$hints knowledge base is on branch '${branch:-detached}', not main (not refreshed);"
  else
    GIT_TERMINAL_PROMPT=0 GIT_SSH_COMMAND="${GIT_SSH_COMMAND:-ssh} -o BatchMode=yes -o ConnectTimeout=4" \
      git -C "$kb" pull --ff-only -q >/dev/null 2>&1 &
    pid=$!
    i=0
    while kill -0 "$pid" 2>/dev/null && [ "$i" -lt "$PULL_WAIT_TENTHS" ]; do sleep 0.1; i=$((i + 1)); done
    if kill -0 "$pid" 2>/dev/null; then
      kill "$pid" 2>/dev/null
      refresh="timed out"
    elif wait "$pid"; then
      refresh="ok"
    else
      refresh="failed"
    fi
    [ "$refresh" != "ok" ] && hints="$hints could not refresh the knowledge base from GitHub ($refresh), using the local copy;"
  fi
fi

echo "ASTA Studio context:"
if [ -n "$kb" ]; then
  version="$(git -C "$kb" log -1 --format='%h, %cs' 2>/dev/null)"
  echo "- Studio knowledge base: $kb (version ${version:-unknown}; read only the pages a task needs; start with constitution/working-with-anna.md when unsure)."
else
  echo "- Studio knowledge base not found. Suggest /asta-studio-core:onboard to set it up: clone github.com/$KB_REPO and set ASTA_STUDIO_KB if it is not in ~/Developer/asta-studio."
fi
echo "- Reply in the language Anna writes in (Ukrainian or English), never Russian. Code, specs and docs in English."
echo "- Plan before multi-step work. Pick the lightest work lane (quick fix / explore / change / client stage)."
echo "- Mentor mode: a short 'why' at key decisions; check learning/concepts.md levels before explaining; go deep only when asked."
echo "- Simplicity first: name overengineering and offer the simpler version. Suggest a skill or KB update when a step repeats or a fact is stale."

settings="$HOME/.claude/settings.json"
if command -v python3 >/dev/null && [ -f "$settings" ]; then
  python3 -c 'import json,sys; m=json.load(open(sys.argv[1])).get("extraKnownMarketplaces",{}).get("asta-studio-ai-plugins",{}); sys.exit(0 if m.get("autoUpdate") is True else 1)' "$settings" 2>/dev/null || hints="$hints plugin auto-update is off;"
fi
[ -n "$hints" ] && echo "- Needs attention:$hints suggest 'синхронізуй все' (asta-studio-core:sync) early in the session."
exit 0
