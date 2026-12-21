# Issue tracker: local markdown

Issues live as markdown files in `docs/issues/`, committed with the code. Nothing to install and no account needed.

## Issues

One file per issue: `docs/issues/NNN-<slug>.md`, where `NNN` is the next free three-digit number.

```markdown
---
status: open
epic: <epic-slug>
blocked_by: [<NNN>, <NNN>]
---

# <title>

## What

<2–4 lines: what changes and why>

## Done when

<observable behavior, checked with the Project section's Verification mode>
```

- **Create**: add the next numbered file with `status: open`. Leave out `epic` and `blocked_by` when they don't apply.
- **List open issues**: `grep -l '^status: open' docs/issues/*.md`
- **Read**: open the file.
- **Edit**: edit the file.
- **Comment**: append a dated line under a `## Notes` heading at the end of the file.
- **Close**: set `status: done` and append `Closed: <one-line note on what changed>`.

## Blocked by

`blocked_by` lists the numbers of the issues that must close first. An issue is ready once every issue it lists is `done`.

## Research issues

A research issue is titled `Research: <question>`. It is done when its findings are written to `docs/research/<slug>.md`. Close it with a note linking that file, then update the issues it blocks to match the findings.

## Epics

An epic is a file in `docs/issues/epics/<epic-slug>.md` holding a title and a one-paragraph goal. Issues join it by setting `epic: <epic-slug>` in their frontmatter.

- **List an epic's issues**: `grep -l '^epic: <epic-slug>$' docs/issues/*.md`
- **Close an epic**: once all its issues are `done`, add `status: done` to the epic file.
