---
name: worktree-orchestrator
description: Split a task spec into conflict-free parallel subtasks and generate ready-to-run Git worktree commands plus self-contained executor prompts. Use when running multiple AI agents on the same repository in parallel.
---

# Worktree Orchestrator

Prepare safe parallel execution across multiple AI agents using isolated Git worktrees.

## Steps

1. Read the task spec (or break down the user's request) and map the file footprint of every subtask.
2. Check for **overlap**:
   - Subtasks editing distinct files/modules can run **in parallel**.
   - Subtasks sharing files, database migrations, or shared contracts must run **sequentially** (or be grouped into one subtask).
3. For each parallel subtask, assign:
   - A short branch name using Conventional prefixes (`feat/...`, `fix/...`, `refactor/...`, `test/...`).
   - A worktree path outside the main checkout (e.g., `../.worktrees/<repo>/<branch-slug>`).
   - A recommended model tier (fast/cheap model for well-scoped execution).
4. Output:
   - Exact `git worktree add` commands (or `wt.sh new <branch>` if available).
   - One self-contained, copy-paste executor prompt per subtask (goal, target files allow-list, acceptance criteria, verification commands, and explicit guardrail not to touch files outside scope).
   - A merge and cleanup checklist (`git worktree remove` + `git branch -d`).

## Completion Criteria

- No two parallel subtasks share any file in their allow-list.
- Every executor prompt is self-contained and includes verification commands.
- Cleanup steps are included so temporary worktrees are not left behind.
