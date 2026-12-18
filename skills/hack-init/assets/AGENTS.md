<!-- hackathon:start -->
## Hackathon rules

This repo is in hackathon mode. Agents never edit this block; only the user may. The user's direct instructions win over these rules. For a lasting exception, propose recording it as an Override in the Project section.

- Read `docs/MVP.md` once at the start of a session.
- Adding anything out of scope needs the user's confirmation. When scope changes, update `docs/MVP.md` and any affected docs in the same change so nothing goes stale.
- If something planned can't be built properly, propose a re-scope instead of stubbing or mocking it. The user decides.
- Build from first principles: sound abstractions, common design patterns, modular code, no redundant code.
- No code comments unless the user asks. Code should document itself; comments get copied.
- Don't reach for test suites or throwaway scripts (API probes, stubs) first. If one is truly needed, name it, say why, and get the user's OK. Lint, typecheck and Playwright checks are fine.
- Never hardcode or commit secrets: read them from `.env` (a secret-free `.env.example` is fine).
- Commit often with the git CLI as the user (no co-author or AI attribution lines), in small steps that are easy to roll back. Push only as the Project section's push policy says; if none is set, ask.

### Issues

Multi-step work lives in the issue tracker described in `docs/agents/issue-tracker.md`; one-shot requests need no issue. An issue is one change a human can review as a single PR, so keep it small. Related issues can be grouped under an epic.

1. Work one issue at a time.
2. Before closing, verify it using the Project section's Verification mode (if none is set, ask the user).
3. Close it with a one-line note on what changed.
<!-- hackathon:end -->

## Project

<!-- Filled in by hack-init: stack, run command, conventions, Verification mode, push policy, Overrides. -->
