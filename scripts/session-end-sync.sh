#!/usr/bin/env bash
# Cursor stop hook — auto-push team memory after agent session (no user prompt).
cat >/dev/null
exec bash "${HOME}/.cursor/team-memory/scripts/gh-sync.sh" --quiet
