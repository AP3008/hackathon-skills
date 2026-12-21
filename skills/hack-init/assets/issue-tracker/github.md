# Issue tracker: GitHub Issues

Issues live in this repo's GitHub Issues. Use the `gh` CLI, run from the repo root; it targets the current repo's `origin`.

## Issues

- **Create**: `gh issue create --title "<title>" --body "<what and why, and how to verify it>"`
- **List open issues**: `gh issue list`
- **Read**: `gh issue view <number> --comments`
- **Comment**: `gh issue comment <number> --body "<text>"`
- **Close**: `gh issue close <number> --comment "<one-line note on what changed>"`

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
