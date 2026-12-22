# Hackathon Skills

A cross-agent skill package that puts a repo into hackathon mode and guides coding agents from idea to a submittable MVP within 24–48 hours.

## Language

### Setup

**Hackathon repo**:
A project repo that has been initialized by **hack-init** and is therefore in **Hackathon mode**.
_Avoid_: target repo, user repo

**Teammate**:
Anyone who clones a **Hackathon repo** and works in it, with any supported coding agent. People who contribute to this skill package are not Teammates.
_Avoid_: user, collaborator

**Hackathon mode**:
The behavior every coding agent adopts while working inside a **Hackathon repo**, defined entirely by its **Hackathon rules**. It does not follow the user's agent outside that repo.
_Avoid_: MVP mode, sprint mode

**Hackathon rules**:
The standardized, script-owned section of a **Hackathon repo**'s AGENTS.md, identical across repos and refreshed to the installed version whenever **hack-init** re-runs. Agents never edit it.
_Avoid_: philosophy, MVP rules

**Project section**:
The agent-owned section of AGENTS.md holding this repo's stack, run command, conventions, **Verification mode**, **Push policy** and **Overrides**.
_Avoid_: custom section, notes

**Override**:
A user-approved exception to a **Hackathon rule**, recorded in the **Project section** rather than by editing the rule.

**MVP doc**:
`docs/MVP.md`, the product vision: pitch, problem, in/out of scope, and targeted sponsor prizes. Contains no tasks or plan.
_Avoid_: PRD, spec, plan

### Building

**Issue**:
One unit of multi-step work in the **Issue tracker**, sized so a human can review it as a single PR. Stands alone or belongs to an **Epic**. One-shot requests need no issue.
_Avoid_: slice, task, ticket

**Epic**:
An overarching goal made up of many **Issues**.
_Avoid_: feature, milestone

**Research issue**:
An issue for an unknown that must be learned before dependent **Issues** can be planned or built. Titled `Research: <question>`; its findings go in `docs/research/`.
_Avoid_: spike, investigation

**Verification mode**:
How agents check their work in a **Hackathon repo**: human-only, dev-server check, or browser check.
_Avoid_: test mode

**Push policy**:
How agents push commits in a **Hackathon repo**, set during **hack-init**: a separate branch per **Issue** (default, with a PR when `gh` is installed), straight to `main`, or never (the user pushes).

**Issue tracker**:
Where **Issues** and **Epics** live for a **Hackathon repo**: local markdown (default), GitHub Issues, or an MCP-connected tracker (Linear, Jira, …). Agents operate it through `docs/agents/issue-tracker.md`.

### Skills

**hack-init**:
The user-invoked skill that applies the standardized files and runs round 1 of the interview to write the **MVP doc**, **Project section** and **Issue tracker** config, then flows straight into **hack-plan**.

**hack-plan**:
The user-invoked skill that runs rounds 2+ of the interview until the plan is complete, pushing **Issues**, **Epics** and **Research issues** to the **Issue tracker** and revising the **MVP doc** when scope changes. Each round asks every open decision whose prerequisites are settled, up to 12 questions. Re-running it with a topic plans new work as a new **Epic** or stand-alone **Issue**.

**hack-ship**:
The user-invoked skill that checks any finished project before submission: verifies it runs, scans for leaked secrets and loose ends, and writes the README plus a Devpost writeup from the pasted submission requirements.
_Avoid_: polish, finalize
