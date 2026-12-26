---
name: code-reviewer
description: Run an independent, read-only audit of a Git diff against acceptance criteria, edge cases, security, and tests. Use before opening or merging a PR.
---

# Code Reviewer

Audit the **ground-truth diff** in a clean, read-only pass.

## Process

1. Read `git status`, the full diff (`git diff` or `git diff main...HEAD`), and the task spec (if present). Verify every claim directly from the diff rather than trusting prior summaries.
2. Check every changed hunk across five lenses:
   - **Spec fit**: missing acceptance criteria, logic bugs, unhandled edge cases.
   - **Scope**: every edited file matches the task scope; flag debug leftovers and dead code.
   - **Security**: auth/authz checks, injection paths, exposed secrets, unsafe defaults.
   - **Reliability**: error paths, null safety, race conditions, cleanup.
   - **Tests**: external behavior and key edge cases covered at the right seam.
3. Re-run targeted verification commands when practical and record exact results (mark skipped checks explicitly as *unverified*).
4. Emit findings ordered by severity (`CRITICAL`, `HIGH`, `MEDIUM`, `LOW`) with file/line, concrete impact, and smallest fix.

## Output Verdict

End with exactly one verdict: **APPROVE**, **APPROVE WITH NITS**, or **REQUEST CHANGES**.

## Done Bar

- Every modified file in the diff is accounted for.
- Every finding cites an exact location, impact, and remediation.
- Working tree remains untouched (read-only audit).
