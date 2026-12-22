---
name: hack-init
description: Put this repo into hackathon mode. Lays down the standard setup files, then interviews the user to write docs/MVP.md, the AGENTS.md Project section and the issue tracker config, and flows straight into hack-plan.
disable-model-invocation: true
allowed-tools: Bash(sh "${CLAUDE_SKILL_DIR}/scripts/init.sh" *)
---

# hack-init

Put the repo into hackathon mode and run round 1 of the interview: the MVP doc and all setup info. Then continue straight into hack-plan, which runs rounds 2+ in the same session. This skill writes docs and setup files only; run app code, scaffolders or installs only when the user explicitly asks.

Every round follows the Rounds section of `../hack-plan/SKILL.md` (`${CLAUDE_SKILL_DIR}/../hack-plan/SKILL.md`). Read it before asking anything.

## 1. Run the setup script

Run `sh "${CLAUDE_SKILL_DIR}/scripts/init.sh"` from the repo root. Other agents: the `scripts/init.sh` next to this SKILL.md (in npx installs, `.agents/skills/hack-init/scripts/init.sh`). It is safe to re-run: it creates missing files, refreshes the Hackathon rules block in AGENTS.md, and leaves everything else alone. Keep its output for the summary. If it fails, show its message and stop.

## 2. Find what is missing

Each question in step 4 is **answered** when its destination is filled in:

- a `docs/MVP.md` section with text under its heading
- a Project section bullet in `AGENTS.md` (a Project section still holding the `<!-- Filled in by hack-init` placeholder has none)
- `docs/agents/issue-tracker.md` existing

When every question is answered, report "Already initialized" with the script output and stop. Otherwise round 1 asks only the unanswered questions, so an interrupted setup resumes where it left off.

## 3. Get the idea

The idea is the text the user invoked the skill with, or else `docs/MVP.md`'s filled sections. With neither, open with a one-question round, "What are you building? A sentence or your pasted notes." Draft every round 1 recommendation from the idea.

## 4. Round 1

Ask the unanswered questions in one round, in this order:

| # | Question | Recommendation | Written to |
| --- | --- | --- | --- |
| 1 | Pitch | drafted from the idea | MVP: Pitch, one sentence |
| 2 | Problem and who it's for | drafted from the idea | MVP: Problem, 1–2 sentences |
| 3 | In scope / out of scope | the smallest scope that demos the core loop | MVP: In scope, Out of scope, as bullets |
| 4 | Sponsor prizes targeted | the prizes the idea fits, or none | MVP: Sponsor prizes targeted |
| 5 | Stack and run command | inferred from the repo's files and confirmed; in an empty repo, a stack that fits the idea and targeted prizes | Project: Stack, Run |
| 6 | Coding conventions, or Overrides of the Hackathon rules | none | Project: Conventions, Overrides |
| 7 | Issue tracker: local markdown / GitHub Issues via `gh` / an MCP-connected tracker (Linear, Jira, …) | local markdown | `docs/agents/issue-tracker.md` |
| 8 | Verification mode: human-only / dev-server check / browser check | dev-server check; browser check when you have a browser tool (Playwright, Chrome DevTools) | Project: Verification mode |
| 9 | Push policy: a branch per issue (PRs when `gh` is installed) / straight to `main` / the agent never pushes | a branch per issue | Project: Push policy |

**Conflicts**: when `AGENTS.md` held content of its own before the script ran, compare it with the Hackathon rules. Each contradiction is one more question in the round: "Your file says X, the Hackathon rules say Y. Keep which?", recommending the rule unless theirs is clearly project-specific. Keeping theirs records it under Overrides. Past the 12-question cap, the rest go in a short round 2 before hack-plan.

**Tracker checks**, once question 7 is answered:

- **GitHub Issues**: confirm `gh auth status` succeeds and `origin` is on GitHub. If either fails, ask one follow-up question.
- **MCP**: find the tracker, project and team through the MCP server's tools. They appear in the summary rather than as another question.

## 5. Write

- **`docs/MVP.md`**: the answers to 1–4 in tight wording. Vision only: no tasks, and nothing the user didn't confirm.
- **`AGENTS.md`**: replace the placeholder in the Project section (or add the missing bullets) with:

  ```markdown
  - **Stack**: <stack>
  - **Run**: `<run command>`
  - **Conventions**: <conventions, or none>
  - **Verification mode**: <mode>
  - **Push policy**: <policy>
  - **Overrides**: <overrides, or none>
  ```

  The Hackathon rules block and the Project section together stay within 60 lines. Leave the block between the `hackathon` markers and any content of the user's own as they are.
- **`docs/agents/issue-tracker.md`**: copy `${CLAUDE_SKILL_DIR}/assets/issue-tracker/<local-md|github|mcp>.md` and fill in its specifics.

## 6. Hand off

Print one summary of the files created or changed, drawing on the script output. Commit those files as the user, and push as the new push policy says. Then continue straight into hack-plan by following `../hack-plan/SKILL.md` from its step 1, with the files just written already in context.
