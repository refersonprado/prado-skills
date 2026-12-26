---
name: session-handoff
description: Capture the current working state of a repository into a concise STATE.md file so the next session or a different AI agent can resume immediately without losing context. Use when ending a work session or switching projects.
---

# Session Handoff

Update `STATE.md` so any human or AI agent can pick up the exact context in under 30 seconds.

## Steps

1. Inspect the current repo state: active branch (`git branch --show-current`), pending changes (`git status --short`), recent commits (`git log -n 5 --oneline`), and any existing `STATE.md`.
2. Summarize concisely (**maximum 40–60 lines**):
   - **Last updated**: current date (`YYYY-MM-DD`) and active branch/worktree.
   - **Current Focus**: what is actively being built, debugged, or reviewed.
   - **Recent Decisions**: key choices made in this session (link ADRs when present).
   - **Next 3 Steps**: ordered, concrete actions to resume immediately.
   - **Blockers / Open Questions**: unresolved issues or `None`.
   - **Quick Commands**: dev, test, and lint/build commands if missing.
3. Remove stale items that are already merged or obsolete so `STATE.md` never bloats.
4. Never write secrets, tokens, internal credentials, or sensitive customer data into `STATE.md`.

## Completion Criteria

- `STATE.md` is concise (<= 60 lines), accurate against Git status, and contains concrete next steps.
- No secrets or stale completed items remain.
