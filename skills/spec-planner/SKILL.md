---
name: spec-planner
description: Turn a feature request, bug report, or refactor idea into a concise, verifiable task spec with scope, target file allow-list, acceptance criteria, and verification commands before writing code. Use when planning a task, refining requirements, or delegating work to another agent.
---

# Spec Planner

Create a minimal, unambiguous engineering specification before implementation begins. Do **not** write production code unless explicitly asked.

## Steps

1. Read repository instructions (`AGENTS.md`, `STATE.md`, or equivalent) and only the source files relevant to the request.
2. Clarify high-impact ambiguities (data model, API contract, breaking changes, security boundaries) before finalizing the spec. Ask concise questions when needed.
3. Produce a task spec (default path: `docs/tasks/<id>-<slug>.md`, or directly in chat if the repo has no `docs/tasks/` folder) containing:
   - **Goal**: 1–3 sentences describing the desired outcome.
   - **Non-Goals**: explicit list of what is out of scope.
   - **Target Files (Allow-List)**: exact files expected to be created or modified.
   - **Acceptance Criteria**: observable, testable checkboxes covering happy paths and edge cases.
   - **Verification Commands**: exact test, lint, typecheck, or build commands.
   - **Risks / Rollback**: migrations, compatibility concerns, or new dependencies (if any).
4. If the task is large, propose smaller sequential or parallel subtasks with **non-overlapping file footprints**.

## Completion Criteria

- Every acceptance criterion is concrete and testable.
- Target files are explicitly listed so an executor model does not crawl or edit unrelated code.
- No production code was modified during planning.
