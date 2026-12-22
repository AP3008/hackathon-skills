---
name: hack-plan
description: Grill the user in rounds about the hackathon project until the plan is complete, then push issues (grouped into epics where useful) and research issues to the issue tracker. Re-run with a topic to plan new work; revises docs/MVP.md when scope changes.
disable-model-invocation: true
---

# hack-plan

Grill the user until the hackathon plan is complete, then push it to the issue tracker so anyone with any agent can pick up an issue and build it. This skill writes docs and issues only; build something only when the user explicitly asks.

## 1. Read

Read each of these, skipping what is already in context (as when hack-init hands off):

- `docs/MVP.md`
- the `## Project` section of `AGENTS.md`
- `docs/agents/issue-tracker.md`, the manual for this repo's tracker: every tracker operation and the issue format come from it
- every issue in the tracker, open and closed

If `docs/MVP.md` is missing or has an empty section, or `docs/agents/issue-tracker.md` is missing, stop and tell the user to run hack-init first (`/hack-init`, or `$hack-init` in Codex).

Look up repo facts yourself (what is built, the stack, existing files), through a subagent when your agent has one. The user answers decisions; the repo answers facts.

## 2. Pick the mode

- **Full plan**: the tracker has no issues. The design tree covers the whole MVP.
- **Re-run**: the tracker has issues. The design tree covers one topic: the text the user invoked the skill with, or, when invoked bare, the answer to an opening one-question round, "What do you want to plan?", recommending the next in-scope `docs/MVP.md` item that has no issues yet. Keep the tree inside that topic and the open issues it affects.

## 3. Grill

Run rounds (see Rounds) until the frontier is empty. Branches worth probing: the core loop, data, integrations and APIs, sponsor-prize requirements, the demo-critical path, and what to cut if time runs short. Follow the user's direction on how to break down and order the work.

- **Unknowns**: anything that needs learning beyond the repo (an API's limits, a sponsor SDK, feasibility) becomes a research issue in the plan. Record it and keep grilling; the interview never waits on research.
- **Scope changes**: when an answer changes the pitch, problem, scope or targeted prizes, say so in the next round ("this changes In scope: …"). The `docs/MVP.md` edit goes out with the push.

## Rounds

The format of every round, in hack-plan and in hack-init's round 1.

Map the plan as a **design tree**: every decision branches into the decisions that hang off it. The **frontier** is every decision whose prerequisites are settled: the questions you can ask now without guessing at answers you have not heard. Ask the whole frontier in one round, up to 12 questions. When the frontier holds more, ask the 12 that change the plan most and carry the rest to the next round. A question that depends on another still open this round belongs to a later round. Wait for the answers, recompute the frontier, and ask again. The frontier is empty when every branch is visited and nothing is silently assumed.

The user can answer each question with yes, a veto, another option, or a request to discuss it. A question that needs more clarity goes back on the frontier, with a revised recommendation in the next round.

Number each question, give your recommended answer, and word it so "yes" accepts the recommendation:

```
❓ **Q1** - **<title>**: <question, with choices where useful>

➡️ <recommended answer>

---

❓ **Q2** - **<title>**: <question>

➡️ <recommended answer>
```

## 4. Prepare the plan

Draft every epic and issue in full, in the issue format from `docs/agents/issue-tracker.md`. A decision that surfaces while drafting goes back to the user as another round before the summary.

- **Issue**: one change a human can review as a single PR. The title says what changes, in plain words.
- **Epic**: groups issues when a goal spans several. A re-run produces a new epic or a stand-alone issue.
- **Research issue**: one per unknown from step 3.
- **Blocked by**: only where truly needed, research issues included.
- Leave out estimates, priorities and test tasks.
- On a re-run, match the draft against existing issues by meaning, so each change lands as an edit or close of an open issue rather than a duplicate. Closed issues stay as they are.

## 5. Confirm

Show one summary, then ask "Push?":

- each epic with its title and issue count (on a re-run, new issues counted per epic)
- research issues, by title
- on a re-run, every edited or closed issue, by title
- the `docs/MVP.md` diff

Show individual issues only when the user asks. Revise until the user says yes. When the plan holds no adds, edits or closes, say "No changes" and stop.

## 6. Push

Through `docs/agents/issue-tracker.md`, create the epics, then each issue after the issues that block it, then apply the edits and closes. Apply the `docs/MVP.md` edit, keeping it vision only. Commit the doc changes and push as the Project section's push policy says. Report what was created, edited and closed.
