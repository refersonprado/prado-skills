---
name: session-handoff
description: Write a tight, staleness-aware STATE.md handoff so the next session or agent can resume immediately.
disable-model-invocation: true
---

# Session Handoff

Capture the live repository state into a crisp `STATE.md` (maximum 60 lines) tailored for a fresh agent context.

## Process

1. Check live Git facts (`git branch --show-current`, `git status --short`, `git log -n 5 --oneline`) and read the existing `STATE.md` if present.
2. Start `STATE.md` with the current timestamp (`YYYY-MM-DD HH:MM`) and a one-line staleness notice telling the next agent to re-verify branches, PRs, and files before acting.
3. Write only live, non-duplicated context — link specs, ADRs, issues, commits, and diffs by path or URL instead of copying their contents:
   - **Current Focus**: active goal (tailor to user arguments if passed).
   - **Recent Decisions**: 1-line entries pointing to ADRs/commits.
   - **Next 3 Steps**: ordered, concrete actions.
   - **Suggested Skills**: skills the next agent should invoke (e.g., `code-reviewer`, `spec-planner`).
   - **Blockers / Quick Commands**: open blockers and dev/test/lint commands.
4. Prune resolved items and redact all secrets, tokens, credentials, and personal data.

## Done Bar

- `STATE.md` is <= 60 lines, timestamped, staleness-warned, and matches live Git state.
- Existing artifacts are linked rather than duplicated.
- Zero sensitive values appear anywhere in `STATE.md`.
