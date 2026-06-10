# Decision Journal

- date: 2026-06-10
- domain: tooling
- topic: team-memory-bank
- author: hnrana
- participants: hnrana, cursor

## Context

GitHub repo `himelnagrana/team-memory` was never created. User wants to present the idea to the team first (not share setup yet), interactive/automatic local setup, and gh-integrated auto-push after sessions without user prompts.

## Decision

1. **PROPOSAL.md** — team-facing idea doc; adoption is optional
2. **setup.sh** — interactive wizard with `detect-environment.sh` (Cursor, git, gh, Claude paths)
3. **Local-only default** — `remote: null` until team adopts; removed invalid GitHub URLs
4. **Auto-sync** — `gh-sync.sh` + Cursor `stop` hook; agents run sync without asking when `autoSync: true`
5. **create-github-repo.sh** — creates remote via `gh api` only after explicit adoption

## Why

- Separates pitching the idea from operational rollout
- Detects existing Cursor context-diary instead of manual paths
- Auto-sync matches “push after every session” without per-session approval

## Alternatives considered

- Share `cursor-setup/` immediately — rejected; team should accept proposal first
- Manual git push only — rejected; user wants automatic gh-backed sync

## Follow-ups

- [ ] Share PROPOSAL.md with team
- [ ] Run `gh auth login` when ready to create remote
- [ ] `bash cursor-setup/setup.sh` option 2 after adoption

## References

- PROPOSAL.md
- cursor-setup/setup.sh
- scripts/gh-sync.sh
