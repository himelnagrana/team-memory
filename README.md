# Team Memory Bank

Shared decision journal for the team. Agents and humans read topic history before working and append entries after decision-heavy sessions.

## Layout

```
<domain>/<topic>/
  INDEX.md
  YYYY-MM-DD-<username>-<slug>.md
  YYYY-MM-DD-<username>-<slug>.json
```

## Contributing

1. Clone this repo to `~/.cursor/team-memory`
2. Copy `~/.cursor/team-memory-config.example.json` → `team-memory-config.json` and set your `username`
3. Ensure Cursor rules include `team-memory-bank.mdc` (always apply)
4. After a decision session, write entry pair + update topic `INDEX.md`
5. Commit: `memory(<domain>/<topic>): <slug> by <username>`

## Onboarding

See [ONBOARDING.md](ONBOARDING.md).

## Domains

| Domain | Use for |
|--------|---------|
| `frontend` | UI, client apps, styling |
| `backend` | APIs, services, data layer |
| `infra` | Deploy, CI/CD, hosting |
| `tooling` | Cursor rules, skills, dev workflow |
| `security` | Auth, hardening, audits |
| `testing` | Test strategy, QA |
