# Issue tracker: MCP

Issues live in an external tracker connected through an MCP server. Use that server's tools for every operation, never the tracker's web UI or raw API.

- **Tracker**: <tracker name, e.g. Linear or Jira>
- **Project**: <project or board key>
- **Team**: <team key, if the tracker has teams>

## Issues

Every issue description has two sections:

```markdown
## What

<2–4 lines: what changes and why>

## Done when

<observable behavior, checked with the Project section's Verification mode>
```

Check the server's tool list for the exact names. Every tracker supports these operations:

- **Create**: create an issue in the project above with a title and a description in the format above.
- **List open issues**: list the project's issues filtered to open states.
- **Read**: fetch the issue by its key, then its comments.
- **Edit**: update the issue's title or description.
- **Comment**: add a comment to the issue.
- **Close**: comment a one-line note on what changed, then move the issue to the tracker's done state.

## Blocked by

Use the tracker's own blocking relation (Linear: "blocked by"; Jira: an "is blocked by" link). If it has none, end the description with a line `Blocked by <key>, <key>`. An issue is ready once every issue blocking it is done.

## Research issues

A research issue is titled `Research: <question>` and carries a `research` label, created if the tracker lacks it. It is done when its findings are written to `docs/research/<slug>.md`. Close it with a comment linking that file, then update the issues it blocks to match the findings.

## Epics

Use the tracker's own grouping concept:

- **Jira**: an Epic issue type; issues link to it as their parent.
- **Linear**: a parent issue with sub-issues.
- **Other trackers**: their epic or parent-issue feature. If there is none, use a label named after the epic.

Close an epic once all its issues are done.
