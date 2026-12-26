# code-reviewer

Runs an independent, read-only review of your real Git diff before opening or merging a PR.

## What It Checks

- Correctness against acceptance criteria and edge cases
- Scope creep, debug leftovers, and dead code
- Security hygiene (auth, injection, secrets)
- Error handling, reliability, and test coverage

## Prerequisites

Git (and optionally a task spec to verify against).

## Example Prompt

```text
Use code-reviewer to audit my changes on this branch against main.
```
