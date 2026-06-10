#!/usr/bin/env python3
"""Print shell-safe exports from ~/.cursor/team-memory-config.json."""
import json
import os
import shlex
import sys

path = os.path.expanduser("~/.cursor/team-memory-config.json")
if not os.path.isfile(path):
    sys.exit(1)

c = json.load(open(path))
github = c.get("github") or {}
owner = github.get("owner") or ""
repo = github.get("repo") or "team-memory"
auto = "true" if c.get("autoSync", True) else "false"

pairs = {
    "STORAGE": c.get("storagePath", ""),
    "USERNAME": c.get("username", ""),
    "REMOTE": c.get("remote") or "",
    "AUTO_SYNC": auto,
    "GH_OWNER": owner or "",
    "GH_REPO": repo,
}
for k, v in pairs.items():
    print(f"{k}={shlex.quote(str(v))}")
