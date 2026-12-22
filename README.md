# hackathon-skills

Agent skills that put a repo into **hackathon mode**. They guide any coding agent (Claude Code, Cursor, Codex) from idea to a working, submittable MVP in 24–48 hours. They help you plan the best version of your idea, then keep agents on that plan with small, reviewable commits and no unrequested test suites.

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

Run this in your hackathon repo, then commit the result. Teammates get the skills on `git clone` with no extra step.

```sh
npx skills add AP3008/hackathon-skills -a claude-code -a cursor -a codex -y
git add .agents/skills .claude/skills skills-lock.json
```

To update later, run `npx skills update -p`.

### Claude Code plugin (solo)

```
/plugin marketplace add AP3008/hackathon-skills
/plugin install hackathon-skills@hackathon-skills
```

Each teammate must install the plugin themselves.

### Pin a version

Every release is tagged `vX.Y.Z`. To pin one:

```sh
npx skills add AP3008/hackathon-skills@v0.1.0 -a claude-code -a cursor -a codex -y
```

```
/plugin marketplace add AP3008/hackathon-skills#v0.1.0
```

## Invoking

| Agent | Command |
| --- | --- |
| Claude Code | `/hack-init` (plugin: `/hackathon-skills:hack-init` always works) |
| Cursor | `/hack-init` |
| Codex | `$hack-init` |

## Troubleshooting

**Claude Code on Windows doesn't see the skills.** `.claude/skills/` holds symlinks, and Git for Windows checks them out as plain files when symlinks are disabled. Re-run the install with `--copy`.

## Adding a skill

Create `skills/<name>/` containing:

- `SKILL.md` with `name: <name>` and `disable-model-invocation: true`
- `agents/openai.yaml` (copy an existing one; Codex needs it to stay user-invoked)
- optional `scripts/` and `assets/`

Then add a row to the Skills table above.
