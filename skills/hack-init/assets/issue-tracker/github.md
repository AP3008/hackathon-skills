# Issue tracker: GitHub Issues

Issues live in this repo's GitHub Issues. Use the `gh` CLI, run from the repo root; it targets the current repo's `origin`.

## Issues

Every issue body has two sections:

```markdown
## What

<2–4 lines: what changes and why>

## Done when

<observable behavior, checked with the Project section's Verification mode>
```

- **Create**: `gh issue create --title "<title>" --body "<body>"`
- **List open issues**: `gh issue list`
- **Read**: `gh issue view <number> --comments`
- **Edit**: `gh issue edit <number> --title "<title>" --body "<body>"`
- **Comment**: `gh issue comment <number> --body "<text>"`
- **Close**: `gh issue close <number> --comment "<one-line note on what changed>"`

## Blocked by

End the body with a line `Blocked by #<number>, #<number>`. An issue is ready once every issue it lists is closed.

## Research issues

A research issue is titled `Research: <question>` and carries the `research` label:

```sh
gh label create research 2>/dev/null; gh issue create --title "Research: <question>" --label research --body "<body>"
```

It is done when its findings are written to `docs/research/<slug>.md`. Close it with a comment linking that file, then update the issues it blocks to match the findings.

## Epics

An epic is a parent issue with the label `epic`; its issues are GitHub sub-issues of it.

- **Create an epic**: `gh label create epic 2>/dev/null; gh issue create --title "<epic title>" --label epic --body "<goal>"`
- **Add an issue to an epic**:

  ```sh
  parent=$(gh issue view <epic-number> --json id -q .id)
  child=$(gh issue view <issue-number> --json id -q .id)
  gh api graphql -f query='mutation($p: ID!, $c: ID!) { addSubIssue(input: {issueId: $p, subIssueId: $c}) { issue { number } } }' -f p="$parent" -f c="$child"
  ```

  If that fails (for example, sub-issues are unavailable), put `Part of #<epic-number>` in the issue body instead.
- **List epics**: `gh issue list --label epic`
- **Close an epic**: once all its sub-issues are closed, `gh issue close <epic-number>`.
