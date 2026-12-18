# Hackathon Skills

A cross-agent skill package that puts a repo into hackathon mode and guides coding agents from idea to a submittable MVP within 24–48 hours.

## Language

### Setup

**Hackathon repo**:
A project repo that has been initialized by **hack-init** and is therefore in **Hackathon mode**.
_Avoid_: target repo, user repo

**Hackathon mode**:
The behavior every coding agent adopts while working inside a **Hackathon repo**, defined entirely by its **Hackathon rules**. It does not follow the user's agent outside that repo.
_Avoid_: MVP mode, sprint mode

**Hackathon rules**:
The standardized, script-owned section of a **Hackathon repo**'s AGENTS.md, identical across repos and refreshed on package updates. Agents never edit it.
_Avoid_: philosophy, MVP rules

**Project section**:
The agent-owned section of AGENTS.md holding this repo's stack, run command, conventions, **Verification mode** and **Overrides**.
_Avoid_: custom section, notes

**Override**:
A user-approved exception to a **Hackathon rule**, recorded in the **Project section** rather than by editing the rule.

**MVP doc**:
`docs/MVP.md`, the product vision: pitch, problem, in/out of scope, and targeted sponsor prizes. Contains no tasks or plan.
_Avoid_: PRD, spec, plan

### Building

**Slice**:
A vertical, user-visible piece of behavior tracked as one issue, verified end to end before it is closed.
_Avoid_: task, ticket, feature

**Research issue**:
An issue for an unknown that must be learned before dependent **Slices** can be planned or built.
_Avoid_: spike, investigation

**Verification mode**:
How agents check their work in a **Hackathon repo**: human-only, dev-server check, or browser check.
_Avoid_: test mode

**Issue tracker**:
Where **Slices** live for a **Hackathon repo**: local markdown (default), GitHub Issues, or an MCP-connected tracker.

### Skills

**hack-init**:
The user-invoked skill that applies the standardized files and runs round 1 of the interview to write the **MVP doc**, **Project section** and **Issue tracker** config, then flows straight into **hack-plan**.

**hack-plan**:
The user-invoked skill that runs rounds 2+ of the interview until the plan is complete, pushing **Slices** and **Research issues** to the **Issue tracker** and revising the **MVP doc** when scope changes. Can be re-run.

**hack-ship**:
The user-invoked skill that verifies the app runs, reports loose ends, and writes submission assets.
_Avoid_: polish, finalize
