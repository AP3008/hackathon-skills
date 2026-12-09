# Issue tracker: Linear

Issues and specs for this repo live in Linear: project **hackathon-skills** (`P-ADA-4`), team **ADA**. Use the Linear MCP tools (`mcp__claude_ai_Linear__*`) for all operations.

## Conventions

- **Create an issue**: `save_issue` with `team: "ADA"`, `project: "hackathon-skills"`, `title`, `description` (Markdown, real newlines). Put agent-specific detail (plans, file lists, repro logs) in a collapsible `>>> Agent notes` … `>>>` section at the end of the description. Check `list_issues` for an existing match first to avoid duplicates.
- **Read an issue**: `get_issue` with the identifier (e.g. `ADA-12`), then `list_comments` for the discussion (`get_issue` doesn't include comments).
- **List issues**: `list_issues` with `project: "hackathon-skills"`, plus `label` / `state` filters as needed. Follow `cursor` while `hasNextPage` is true.
- **Make an issue a sub-issue of a parent**: `save_issue` with `parentId: "<parent identifier>"` (on create or update).
- **Comment on an issue**: `save_comment` with the issue identifier and `body`.
- **Apply / remove labels**: `save_issue` with `id` and `addLabels` / `removeLabels`. Never use `labels` for this; it replaces the whole label set.
- **Close**: `save_issue` with `id` and `state: "Done"` (or `"Canceled"` for wontfix/duplicates), after a closing comment if there's something to say.

## Pull requests as a triage surface

**PRs as a request surface: no.** Linear doesn't hold PRs; triage covers Linear issues only.

## When a skill says "publish to the issue tracker"

Create a Linear issue in project `hackathon-skills` as in **Create an issue** above.

## When a skill says "fetch the relevant ticket"

Read it as in **Read an issue** above.

## Wayfinding operations

Used by `/wayfinder`. The **map** is a single issue with **child** issues as tickets. The `wayfinder:*` labels already exist in the workspace.

- **Map**: a single issue labelled `wayfinder:map`, holding the Notes / Decisions-so-far / Fog body.
- **Child ticket**: an issue with `parentId` set to the map. Labels: `wayfinder:<type>` (`research`/`prototype`/`grilling`/`task`). Once claimed, the ticket is assigned to the driving dev.
- **Blocking**: Linear's native issue relations: `save_issue` with `blockedBy: ["ADA-n", ...]` (append-only; `removeBlockedBy` to drop). A ticket is unblocked when every blocker is in a completed or canceled state.
- **Frontier query**: list the map's open children (`list_issues` filtered to the project, children of the map), drop any with an open blocker or an assignee; first in map order wins.
- **Claim**: `save_issue` with `id` and `assignee: "me"`, the session's first write.
- **Resolve**: `save_comment` with the answer, then `save_issue` with `state: "Done"`, then append a context pointer (gist + link) to the map's Decisions-so-far (use `patch` to edit the map description).
