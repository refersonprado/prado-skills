---
name: pr-writer
description: Generate a clear, English pull request title, Conventional Commit message, and structured PR description grounded in the real Git diff and test results. Use when preparing commits, pull requests, or merge requests.
---

# PR Writer

Draft crisp, accurate commit messages and PR/MR descriptions strictly from the actual diff and verification performed.

## Steps

1. Inspect `git status`, `git diff --stat`, and the relevant diff (`git diff main...HEAD` or staged changes) plus recent commit history (`git log -n 5 --oneline`).
2. Write the commit/PR title in **English** using **Conventional Commits**:
   - `<type>(<optional-scope>): <short imperative summary>`
   - Types: `feat`, `fix`, `refactor`, `test`, `docs`, `chore`.
3. Draft the PR/MR body using:
   - **Summary**: what changed and why (1–3 sentences).
   - **Changes**: concise bullet list of meaningful changes (no file-by-file noise).
   - **How to Test**: exact commands or steps to reproduce and verify.
   - **Checklist**: acceptance criteria, tests, lint/typecheck, no secrets/debug leftovers.
4. Only claim tests or checks passed if you actually observed them passing in this session; otherwise mark them as unverified/pending.

## Completion Criteria

- Title follows Conventional Commits in English.
- Description matches the real diff and reports test status honestly.
