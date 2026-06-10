# Team Memory — Onboarding (post-adoption only)

Use this **after** the team accepts [PROPOSAL.md](PROPOSAL.md) and creates a GitHub org/repo.

## Each developer

```bash
bash ~/.cursor/team-memory/cursor-setup/setup.sh
```

Pick option **3) Connect existing GitHub repo** and paste the team remote URL.

Or clone first:

```bash
git clone git@github.com:YOUR_ORG/team-memory.git ~/.cursor/team-memory
bash ~/.cursor/team-memory/cursor-setup/setup.sh
```

## Verify

```bash
bash ~/.cursor/team-memory/cursor-setup/detect-environment.sh
```

Restart Cursor. After a decision session, entries should appear in the remote without manual push prompts.
