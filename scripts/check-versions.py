#!/usr/bin/env python3
"""Check plugin versions before a release reaches anyone.

Usage: python3 scripts/check-versions.py [BASE] [HEAD]
  BASE  commit to compare against (default: origin/main)
  HEAD  commit to check (default: HEAD)

Fails when:
  - a plugin's files changed between BASE and HEAD but its version did not go up
    (installed copies only update when the version changes);
  - plugin.json and the plugin's entry in .claude-plugin/marketplace.json disagree.

Run by the `sync` skill before pushing and by .github/workflows/plugin-versions.yml.
"""

import json
import subprocess
import sys

MARKETPLACE = ".claude-plugin/marketplace.json"


def git(*args, check=True):
    result = subprocess.run(["git", *args], capture_output=True, text=True)
    if check and result.returncode != 0:
        sys.exit(f"git {' '.join(args)} failed: {result.stderr.strip()}")
    return result


def read_json(commit, path):
    result = git("show", f"{commit}:{path}", check=False)
    return json.loads(result.stdout) if result.returncode == 0 else None


def semver(version):
    return tuple(int(part) for part in version.split("-")[0].split("."))


def main():
    base = sys.argv[1] if len(sys.argv) > 1 else "origin/main"
    head = sys.argv[2] if len(sys.argv) > 2 else "HEAD"
    if set(base) <= {"0"}:  # first push of a branch: nothing to compare with
        base = None
    elif git("cat-file", "-e", f"{base}^{{commit}}", check=False).returncode != 0:
        print(f"Base {base} not found; only checking that manifests agree.")
        base = None

    marketplace = read_json(head, MARKETPLACE)
    errors = []
    for entry in marketplace["plugins"]:
        name, source = entry["name"], entry["source"].removeprefix("./")
        manifest_path = f"{source}/.claude-plugin/plugin.json"
        manifest = read_json(head, manifest_path) or {}
        version = manifest.get("version")

        if version != entry.get("version"):
            errors.append(f"{name}: plugin.json has {version}, marketplace.json has {entry.get('version')}")
            continue
        if base is None:
            print(f"ok  {name} {version}")
            continue

        changed = git("diff", "--quiet", base, head, "--", source, check=False).returncode != 0
        old = (read_json(base, manifest_path) or {}).get("version")
        if changed and old is not None and semver(version) <= semver(old):
            errors.append(f"{name}: files changed but version is still {version} (was {old}); bump it in plugin.json and marketplace.json")
        else:
            print(f"ok  {name} {old or 'new'} -> {version}" if changed else f"ok  {name} {version} (unchanged)")

    for error in errors:
        print(f"ERROR  {error}")
    sys.exit(1 if errors else 0)


if __name__ == "__main__":
    main()
