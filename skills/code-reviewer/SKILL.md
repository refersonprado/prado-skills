---
name: code-reviewer
description: Perform an independent, read-only code review of a Git diff or branch against acceptance criteria, edge cases, security hygiene, tests, and scope creep. Use before opening or merging a pull request.
---

# Code Reviewer

Audit the **actual diff** in a clean, read-only pass. Do **not** modify files unless explicitly asked to apply fixes.

## Steps

1. Inspect the full change set (`git status`, `git diff`, or `git diff main...HEAD` depending on what the user specifies) and the task spec if one exists.
2. Never rely solely on an executor's summary — verify behavior directly from the diff and surrounding code.
3. Evaluate:
   - **Correctness & Spec Fit**: missing acceptance criteria, logic bugs, off-by-one errors, unhandled edge cases.
   - **Scope Hygiene**: unrelated refactors, dead code, debug logs, unrequested edits.
   - **Security**: auth/authorization gaps, injection risks, hardcoded secrets, `.env` leaks, unsafe defaults.
   - **Reliability**: error handling, null/undefined safety, race conditions, resource cleanup.
   - **Tests**: whether changed behavior and key edge cases have focused, meaningful tests.
4. Re-run targeted verification commands when practical and note what was or was not verified.
5. Report findings ordered by severity (`CRITICAL`, `HIGH`, `MEDIUM`, `LOW`) with file paths, line numbers, impact, and a concrete fix. End with a verdict: **APPROVE**, **APPROVE WITH NITS**, or **REQUEST CHANGES**.

## Completion Criteria

- Verdict is grounded in the real diff and states any unverified gaps.
- Every finding includes location, impact, and actionable remediation.
- No files were edited unless the user requested fixes.
