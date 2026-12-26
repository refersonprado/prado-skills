---
name: worktree-orchestrator
description: Split a task spec into conflict-free parallel Git worktrees with self-contained executor prompts.
disable-model-invocation: true
---

# Worktree Orchestrator

Turn a task spec into a **non-overlapping** parallel execution plan using isolated Git worktrees.

## Process

1. Read the task spec and map the **file footprint** of each subtask.
2. Partition subtasks strictly:
   - Distinct file footprints run **in parallel**.
   - Shared files, migrations, or coupled contracts run **sequentially** (or merge into one subtask).
3. For each parallel subtask, assign:
   - Branch using Conventional prefixes (`feat/...`, `fix/...`, `refactor/...`, `test/...`).
   - Worktree path outside the main checkout (`../.worktrees/<repo>/<branch-slug>`).
   - Minimum viable model tier (fast/cheap executor for scoped specs).
4. Emit:
   - Ready-to-run `wt.sh new <branch>` (or `git worktree add -b <branch> <path>`) commands.
   - One self-contained executor prompt per subtask containing: goal, **allow-list**, acceptance criteria, exact verification commands, and escalation rule (escalate after two identical failures).
   - Post-merge cleanup commands (`wt.sh clean <branch>` or `git worktree remove` + `git branch -d`).

## Done Bar

- Every pair of parallel subtasks has zero overlapping files in its allow-list.
- Every executor prompt stands alone in a fresh context window.
- Cleanup commands are listed for every created worktree.
