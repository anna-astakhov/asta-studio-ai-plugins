#!/usr/bin/env bash
# ASTA Studio session context. Prints a short reminder that Claude Code adds to the session.
# Keep it short: it is paid for in every session.

kb=""
for candidate in \
  "${ASTA_STUDIO_KB:-}" \
  "$HOME/Developer/asta-studio/asta-studio-knowledge-base" \
  "$HOME/Developer/asta-studio-knowledge-base" \
  "$HOME/Documents/Projects/asta-studio/asta-studio-knowledge-base" \
  "$HOME/Projects/asta-studio/asta-studio-knowledge-base" \
  "$HOME/asta-studio-knowledge-base"; do
  if [ -n "$candidate" ] && [ -f "$candidate/AGENTS.md" ]; then
    kb="$candidate"
    break
  fi
done

echo "ASTA Studio context:"
if [ -n "$kb" ]; then
  echo "- Studio knowledge base: $kb (read only the pages a task needs; start with constitution/working-with-anna.md when unsure)."
else
  echo "- Studio knowledge base not found. Suggest /asta-studio-core:onboard to set it up (or set ASTA_STUDIO_KB)."
fi
echo "- Reply in the language Anna writes in (Ukrainian or English), never Russian. Code, specs and docs in English."
echo "- Plan before multi-step work. Pick the lightest work lane (quick fix / explore / change / client stage)."
echo "- Mentor mode: a short 'why' at key decisions; check learning/concepts.md levels before explaining; go deep only when asked."
echo "- Simplicity first: name overengineering and offer the simpler version. Suggest a skill or KB update when a step repeats or a fact is stale."

# Quick health hints (local only, no network). One line, only when something needs attention.
hints=""
if [ -n "$kb" ] && command -v git >/dev/null; then
  [ -n "$(git -C "$kb" status --porcelain 2>/dev/null | head -1)" ] && hints="$hints unsaved changes in the knowledge base;"
fi
settings="$HOME/.claude/settings.json"
if command -v python3 >/dev/null && [ -f "$settings" ]; then
  python3 -c 'import json,sys; m=json.load(open(sys.argv[1])).get("extraKnownMarketplaces",{}).get("asta-studio-ai-plugins",{}); sys.exit(0 if m.get("autoUpdate") is True else 1)' "$settings" 2>/dev/null || hints="$hints plugin auto-update is off;"
fi
[ -n "$hints" ] && echo "- Needs attention:$hints suggest 'синхронізуй все' (asta-studio-core:sync) early in the session."
exit 0
