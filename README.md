# hackathon-skills

Agent skills that put a repo into **hackathon mode**. They guide any coding agent (Claude Code, Codex, Antigravity CLI, Cursor, and others that read `.agents/skills`) from idea to a working, submittable MVP in 24–48 hours. They help you plan the best version of your idea, then keep agents on that plan with small, reviewable commits and no unrequested test suites.

## Skills

| Skill | What it does |
| --- | --- |
| `hack-init` | Lays down the standard setup files, interviews you for the MVP vision and setup, then flows straight into `hack-plan`. |
| `hack-plan` | Keeps interviewing until the plan is complete, then pushes issues (grouped into epics where useful) and research issues to your issue tracker. Re-run it with a topic to plan new work. |
| `hack-ship` | Works on any finished project: checks that it runs, scans for leaked secrets and loose ends (pushing the ones you pick as issues), and writes the README plus a Devpost writeup from your pasted submission requirements. |

Flow: `hack-init` → `hack-plan` → build issue by issue → `hack-ship`.

All skills are user-invoked only. Agents never trigger them on their own.

## Install

### Teams (recommended)

One person runs this in the hackathon repo and commits the result. Every teammate gets the skills on `git clone`, whatever agent they use.

```sh
npx skills add AP3008/hackathon-skills -a claude-code -a codex -a antigravity-cli -a cursor -y
git add .agents/skills .claude/skills skills-lock.json
```

The skills land in `.agents/skills/`, which Codex, Antigravity CLI and Cursor read; `.claude/skills/` holds symlinks for Claude Code. Other agents that read `.agents/skills` work too.

To update later, run `npx skills update -p`, then re-run hack-init to bring the Hackathon rules in `AGENTS.md` up to date.

### Solo

These install for you only; nothing is committed, so teammates don't get the skills.

- **Global, any agent**: `npx skills add AP3008/hackathon-skills -g -a claude-code -a codex -a antigravity-cli -a cursor -y`
- **Claude Code plugin**:

  ```
  /plugin marketplace add AP3008/hackathon-skills
  /plugin install hackathon-skills@hackathon-skills
  ```

### Pin a version

Every release is tagged `vX.Y.Z`. To pin one:

```sh
npx skills add AP3008/hackathon-skills@v0.1.0 -a claude-code -a codex -a antigravity-cli -a cursor -y
```

```
/plugin marketplace add AP3008/hackathon-skills#v0.1.0
```

## Invoking

| Agent | Command |
| --- | --- |
| Claude Code | `/hack-init` (plugin: `/hackathon-skills:hack-init` always works) |
| Codex | `$hack-init` |
| Antigravity CLI | `/hack-init` |
| Cursor | `/hack-init` |

## Troubleshooting

**Claude Code on Windows doesn't see the skills.** `.claude/skills/` holds symlinks, and Git for Windows checks them out as plain files when symlinks are disabled. Re-run the install with `--copy`.

## Adding a skill

Create `skills/<name>/` containing:

- `SKILL.md` with `name: <name>` and `disable-model-invocation: true`
- `agents/openai.yaml` (copy an existing one; Codex needs it to stay user-invoked)
- optional `scripts/` and `assets/`. Refer to them by paths relative to the SKILL.md, never by an install location or an agent-specific variable.

Tests live in `tests/`, outside `skills/`, so installs don't ship them. Run `sh tests/test-init.sh`.

Then add a row to the Skills table above.
