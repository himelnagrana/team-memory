# Decision Journal

- date: 2026-06-08
- domain: tooling
- topic: team-memory-bank
- author: hnrana
- participants: hnrana, cursor

## Context
The user wanted to extend the personal context diary into a centralized team memory bank: topic directories, username in filenames, multi-contributor discoverability, and shared storage (GitHub, Google Drive, or alternatives). They requested an always-apply rule and companion skill.

## Decision
Introduce a team memory bank system with:

- **Always rule**: `~/.cursor/rules/team-memory-bank.mdc` — read shared context at session start, write decisions at session end
- **Skill**: `~/.cursor/skills/team-memory-bank/` with templates, discovery workflow, and `storage-setup.md`
- **Layout**: `<storagePath>/<domain>/<topic>/INDEX.md` plus `YYYY-MM-DD-<username>-<slug>.{md,json}` entry pairs
- **Config**: `~/.cursor/team-memory-config.json` (example at `team-memory-config.example.json`)
- **Storage default**: private GitHub repo cloned to `~/.cursor/team-memory`; Google Drive and in-project `.cursor/team-memory` as alternatives
- **Integration**: updated `always.mdc` to prioritize team memory over flat personal `~/.cursor/context-diary`; `context-diary` skill now defers to `team-memory-bank` when config exists

## Why
- Topic directories and `INDEX.md` make prior decisions discoverable without scanning a flat folder
- Username in filenames prevents collisions and gives clear attribution
- Git-backed storage gives version history, PR review, and natural agent read/write via clone
- Separating always rule (concise triggers) from skill (templates and setup) keeps rules under token budget

## Alternatives considered
- Replace personal diary entirely with team-only storage; rejected to preserve offline/local fallback when repo is not configured
- Flat team folder with username prefix only (no topic dirs); rejected because topic grouping improves discovery for agents and humans
- Google Drive as default; rejected for dev teams — weaker merge semantics; kept as documented alternative

## Follow-ups
- [x] Create `team-memory` GitHub repo and clone to `~/.cursor/team-memory`
- [x] Copy `team-memory-config.example.json` to `team-memory-config.json` with real username and remote
- [ ] Migrate high-value entries from `~/.cursor/context-diary` into topic folders
- [ ] Share onboarding steps with team (config + clone + username)

## References
- `~/.cursor/rules/team-memory-bank.mdc`
- `~/.cursor/rules/always.mdc`
- `~/.cursor/skills/team-memory-bank/SKILL.md`
- `~/.cursor/skills/team-memory-bank/storage-setup.md`
- `~/.cursor/team-memory-config.json`
