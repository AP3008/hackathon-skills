## Agent skills

### Issue tracker

Issues live in Linear, project `hackathon-skills` (P-ADA-4) in team ADA, managed via the Linear MCP. See `docs/agents/issue-tracker.md`.

### Speaking to user

- Be concise when talking to the user. Sacrifice grammar for the sake of concision.
- Commit directly with the git CLI as the user, not as the agent: use the configured git identity, and add no `Co-Authored-By: Agent` trailer or "Generated with Agent" line.
- Do feature work on a separate branch (e.g. `feat/<name>`), never directly on `main`. Create a pull request against main and clean-up the branch if safe.

### Coding conventions

- Do not use code comments. Code and files should be self-documenting.

### Triage labels

Canonical roles, with `ready-for-agent` → `ready-to-implement` and `ready-for-human` → `needs-me`. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: one `GLOSSARY.md` + `docs/adr/` at the repo root. See `docs/agents/domain.md`.
