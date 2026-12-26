# worktree-orchestrator

Breaks a task spec into conflict-free parallel subtasks and generates `git worktree` commands plus self-contained prompts for executor agents.

## What It Produces

- Parallel vs. sequential execution plan based on file overlap
- Exact `git worktree add` (or `wt.sh new`) commands
- One copy-paste prompt per executor agent with strict file scope
- Cleanup checklist after merge

## Prerequisites

Git with `git worktree` support (built into Git 2.5+).

## Example Prompt

```text
Use worktree-orchestrator to split docs/tasks/004-billing.md into parallel worktrees for cheap executor agents.
```
