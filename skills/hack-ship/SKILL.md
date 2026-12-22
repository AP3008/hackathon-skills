---
name: hack-ship
description: Get a finished project ready to submit. Verifies it runs, scans for leaked secrets and loose ends, and writes the README plus a Devpost writeup from the pasted submission requirements.
disable-model-invocation: true
---

# hack-ship

Check that a finished project is complete, then write the docs a submission needs. It works on any repo, whether or not hack-init set it up. This skill is a validator and a doc writer: it writes docs and issues, and changes code only for a loose end the user says to fix now.

Every round follows the Rounds section of `../hack-plan/SKILL.md`, relative to this skill's folder (the folder holding this SKILL.md), with no question cap: keep running rounds until every open question is settled. Read it before asking anything.

A secret is named only by its kind and location ("OpenAI key, `.env` in a1b2c3"). Its value stays out of every message and file, prefix included.

## 1. Start the checks

Do these together:

- **Scanners**: dispatch the Secrets brief and the Loose-ends brief (below) as two subagents in parallel, each brief as the subagent's prompt. Agents without subagents run both briefs themselves after the run check.
- **Context**: read whichever of these exist: `docs/MVP.md`, the `## Project` section of `AGENTS.md`, `docs/agents/issue-tracker.md`, `docs/submission/`, and every issue in the tracker, open and closed. All are optional.
- **Run check**: take the Run command and Verification mode from the Project section. When either is missing, infer the Run command from the repo (package.json scripts, Makefile, Procfile, compose files, the README) and confirm it in the opening round; the default Verification mode is dev-server check. Run any build or typecheck script first, then:
  - **human-only**: ask the user to start the app and confirm it works.
  - **dev-server check**: start the Run command in the background, wait until it is ready, request its page, then stop it.
  - **browser check**: as dev-server check, plus load the page with the browser tool and read the console for errors.

When the run fails, wait for both scanner reports, show the error and their findings once, and stop: no rounds, no issues, no docs.

## 2. Opening round

Ask, in one round, only what is still open:

- The Run command and Verification mode, when step 1 inferred them.
- Whether to push after committing, when the Project section has no Push policy.
- **Submission requirements**, when the user did not paste them with the invocation:
  - If `docs/submission/requirements.md` exists, ask "Still current?".
  - Otherwise ask the user to paste the hackathon's submission requirements (the Devpost form fields and custom questions).
  - A Devpost link alone is not enough: Devpost pages sit behind a Cloudflare JS challenge and the custom questions behind login. Ask for the pasted text. A non-Devpost URL gets one plain fetch, falling back to a paste.
  - With no requirements, skip devpost.md and say so in the report. The real format is the only format: never present a generic template as the submission form.
- Other docs to write, recommending none unless the requirements call for one.

## 3. Draft

Draft while the scanners run. Facts come from the code, closed issues and `docs/MVP.md` when it exists, plus anything the user tells you (a video URL, a deployed link).

- **`README.md`**: what it is, how it works, how to run it, and every env var the code reads (purpose from `.env.example` or the code, never values). Each setup step matches how the code actually loads its config. Nothing more.
- **`docs/submission/devpost.md`**, only with requirements: one heading per field or question, in the requirements' order, each answer ready to paste. Stay within any stated word or character limit and note the count beside the heading. Leave team fields out; the user fills those in. When the requirements ask for a project story without listing sections, suggest Devpost's default headings: Inspiration / What it does / How we built it / Challenges we ran into / Accomplishments that we're proud of / What we learned / What's next.
- **Requested docs**: `docs/submission/<name>.md`.
- **Pasted requirements**: saved verbatim to `docs/submission/requirements.md`.

On a re-run, existing devpost.md answers and `TODO(you)` lines stay settled unless the code or the requirements changed. Every other field the repo cannot answer goes to a round. The user answers it, or says "leave it" and it becomes a `TODO(you): <what is needed>` line.

## 4. Loose-ends round

Once both scanner reports are in and the opening round is answered, show one numbered report: every scanner finding plus every open issue in the tracker. Then ask which to push as issues, recommending leaked secrets and anything that breaks the run or setup. Push the picked issues right away, through the tracker; they skip step 5's check.

- A new problem becomes a stand-alone issue in the format from `docs/agents/issue-tracker.md`.
- Loose ends that already have an issue go into one stand-alone issue, "Before submit: open issues", that links each of them. Create it, or update it when it already exists.
- With no tracker configured, every loose end goes to the final report instead.
- A leaked secret also gets "rotate this key now"; rewriting git history is the user's call.
- When the user says "fix #N now": push its issue, fix it, verify it with the Verification mode, then close the issue with a one-line note. Commit the fix on its own.

## 5. Write

For each file, show the diff against what exists (or the whole file when new) and ask "Write?". Write only the files the user approves. Commit them as the user, with no co-author or AI attribution lines, then push as the Push policy, or the opening round's answer, says.

## 6. Report

End with **Before you submit**:

- every `TODO(you)` line, with its file
- every loose end still open, with its issue
- keys to rotate
- "No devpost.md: no submission requirements given", when that applies

## Secrets brief

Scan this repository for leaked secrets and report back. Change nothing.

1. History: list every `.env` or `.env.*` file ever committed on any branch, ignoring `.env.example` and `.env.sample`: `git log --all --format='%h' --name-only --diff-filter=A -- '.env' '.env.*' '*/.env' '*/.env.*'`.
2. Tracked files: grep `git ls-files` output for private keys (`-----BEGIN [A-Z ]*PRIVATE KEY-----`), provider key prefixes (`sk-`, `sk_live_`, `AKIA`, `AIza`, `ghp_`, `github_pat_`, `xox[abprs]-`), and quoted values assigned to names containing `key`, `secret`, `token` or `password`.
3. When `gitleaks` is on PATH, also run `gitleaks detect --redact --no-banner`.

Report a numbered list, one finding per line: `file:line` (or file and commit), the kind of secret, and a one-line fix. Name the kind of key and its location; its value stays out of the report, prefix included. A clean scan reports "No findings".

## Loose-ends brief

Scan this repository's code and docs for loose ends before submission and report back. Change nothing. Skip dependencies, build output and vendored code.

- Env vars read in code (`process.env`, `import.meta.env`, `os.environ`, `os.getenv`, and the like) that are missing from `.env.example`, or no `.env.example` when the code reads any.
- Install: a lockfile exists, belongs to a single package manager, and matches the manifest.
- `TODO`, `FIXME` and `HACK` markers, and stubbed or mocked code paths: placeholder data, not-implemented errors, functions returning canned values.
- Hardcoded `localhost`, `127.0.0.1` or other dev URLs in app code.
- Existing docs: broken relative links, and setup steps that name files, scripts or commands that do not exist.

Report a numbered list, one finding per line: `file:line`, what is wrong, and a one-line fix. A clean scan reports "No findings".
