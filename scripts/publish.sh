#!/usr/bin/env bash
set -euo pipefail

# One-time publish after creating the GitHub repo.
# Usage: ./scripts/publish.sh

REPO="git@github.com:himelnagrana/team-memory.git"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"

cd "$ROOT"

if ! git remote get-url origin &>/dev/null; then
  git remote add origin "$REPO"
else
  git remote set-url origin "$REPO"
fi

if ! git ls-remote origin &>/dev/null; then
  echo "Remote repo not found. Create it first:"
  echo "  gh auth login"
  echo "  gh repo create team-memory --private --description 'Shared team decision journal' --confirm"
  echo "Then re-run: $0"
  exit 1
fi

git push -u origin main
echo "Published to https://github.com/himelnagrana/team-memory"
