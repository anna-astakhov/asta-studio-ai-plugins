#!/usr/bin/env python3
"""Turn on auto-update for the asta-studio-ai-plugins marketplace in ~/.claude/settings.json.

Safe to run many times. Adds the marketplace entry if it is missing.
Usage: python3 enable-autoupdate.py
"""
import json
import os
import shutil
import sys

NAME = "asta-studio-ai-plugins"
SOURCE = {"source": "github", "repo": "anna-astakhov/asta-studio-ai-plugins"}
path = os.path.expanduser("~/.claude/settings.json")

settings = {}
if os.path.exists(path):
    with open(path) as f:
        text = f.read().strip()
    if text:
        try:
            settings = json.loads(text)
        except json.JSONDecodeError as e:
            sys.exit(f"~/.claude/settings.json is not valid JSON ({e}); fix it first, nothing was changed.")
    shutil.copy(path, path + ".bak")

markets = settings.setdefault("extraKnownMarketplaces", {})
entry = markets.setdefault(NAME, {"source": SOURCE})
entry.setdefault("source", SOURCE)
changed = entry.get("autoUpdate") is not True
entry["autoUpdate"] = True

os.makedirs(os.path.dirname(path), exist_ok=True)
with open(path, "w") as f:
    json.dump(settings, f, indent=2)
    f.write("\n")
print(("Enabled" if changed else "Already enabled") + f": auto-update for {NAME} in {path}")
