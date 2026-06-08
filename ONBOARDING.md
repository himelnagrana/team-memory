# Team Memory — Onboarding

## 1. Clone

```bash
git clone git@github.com:himelnagrana/team-memory.git ~/.cursor/team-memory
```

## 2. Configure Cursor

Create `~/.cursor/team-memory-config.json`:

```json
{
  "storagePath": "/Users/YOU/.cursor/team-memory",
  "username": "your-github-username",
  "remote": "git@github.com:himelnagrana/team-memory.git",
  "sync": "git"
}
```

Use your GitHub username for `username` (appears in entry filenames).

## 3. Verify rules

These should already exist in `~/.cursor/rules/`:

- `team-memory-bank.mdc` (always apply)
- `always.mdc` (always apply)

Skill: `~/.cursor/skills/team-memory-bank/SKILL.md`

## 4. Write your first entry

After a decision session, the agent will:

1. Create or update `<domain>/<topic>/INDEX.md`
2. Add `YYYY-MM-DD-<username>-<slug>.md` and `.json`
3. Commit and push (when you approve)

## 5. Read before you build

When starting work on a known topic, the agent searches this repo for matching `INDEX.md` and recent entries.
