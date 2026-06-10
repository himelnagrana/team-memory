# Team Memory Bank (local)

Shared decision journal — **local evaluation copy**. No GitHub remote is configured until the team adopts.

## Present the idea to your team

Share [PROPOSAL.md](PROPOSAL.md) — not this setup. Let them decide whether to adopt.

## Your setup

```bash
bash ~/.cursor/team-memory/cursor-setup/setup.sh
```

Choose **local only** until the team agrees. Then create a remote:

```bash
gh auth login
bash ~/.cursor/team-memory/scripts/create-github-repo.sh
```

## Layout

```
<domain>/<topic>/
  INDEX.md
  YYYY-MM-DD-<username>-<slug>.md
  YYYY-MM-DD-<username>-<slug>.json
```

## Auto-sync

After adoption, entries push automatically via `gh` when `autoSync` is true — no prompt per session.
