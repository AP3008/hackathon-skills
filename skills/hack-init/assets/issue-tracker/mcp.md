# Issue tracker: MCP

Issues live in an external tracker connected through an MCP server. Use that server's tools for every operation, never the tracker's web UI or raw API.

- **Tracker**: <tracker name, e.g. Linear or Jira>
- **Project**: <project or board key>
- **Team**: <team key, if the tracker has teams>

## Issues

Check the server's tool list for the exact names. Every tracker supports these operations:

- **Create**: create an issue in the project above with a title and a description covering what and why, and how to verify it.
- **List open issues**: list the project's issues filtered to open states.
- **Read**: fetch the issue by its key, then its comments.
- **Comment**: add a comment to the issue.
- **Close**: comment a one-line note on what changed, then move the issue to the tracker's done state.

## Epics

Use the tracker's own grouping concept:

- **Jira**: an Epic issue type; issues link to it as their parent.
- **Linear**: a parent issue with sub-issues.
- **Other trackers**: their epic or parent-issue feature. If there is none, use a label named after the epic.

Close an epic once all its issues are done.
