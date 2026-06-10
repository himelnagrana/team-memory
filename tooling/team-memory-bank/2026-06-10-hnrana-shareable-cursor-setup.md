# Decision Journal

- date: 2026-06-10
- domain: tooling
- topic: team-memory-bank
- author: hnrana
- participants: hnrana, cursor

## Context

The team memory bank had personal-only rules/skills in `~/.cursor/` and a GitHub content repo, but no installable package for teammates. New members could not easily get the same agent behavior without manual file copying.

## Decision

Add `cursor-setup/` to the team-memory repo as the single source of truth:

- `rules/team-memory-bank.mdc` — consolidated always-apply rule (read at start, write at end)
- `skills/team-memory-bank/` and `skills/context-diary/` — full workflows and templates
- `install.sh` — copies assets to `~/.cursor/`, creates config if missing
- `README.md` — team rollout checklist

Personal `always.mdc` slimmed to a pointer; `team-memory-bank.mdc` holds the operational content.

## Why

- One clone + one script gives every teammate identical agent behavior
- Topic-organized memory repo stays separate from Cursor config installation
- `cursor-setup/` can be versioned and updated via `git pull && ./cursor-setup/install.sh`

## Alternatives considered

- Personal-only skills in each developer's `~/.cursor/skills` — rejected; no shared update path
- Embedding rules inside each project repo — valid for single-product teams; documented in storage-setup.md as alternative

## Follow-ups

- [ ] Push `cursor-setup/` to GitHub after user approves
- [ ] Invite teammates with ONBOARDING.md link

## References

- `cursor-setup/README.md`
- `cursor-setup/install.sh`
- `~/.cursor/team-memory-config.json`
