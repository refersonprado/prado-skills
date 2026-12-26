---
name: spec-planner
description: Synthesize the current conversation and codebase into a crisp task spec with testing seams, allow-list, and acceptance criteria.
disable-model-invocation: true
---

# Spec Planner

Synthesize what is already settled into a verifiable task spec. Skip interviewing — if requirements still have an open frontier, run `grilling` first.

## Process

1. Read `AGENTS.md`, `STATE.md`, relevant ADRs, and the minimum source files needed to verify facts.
2. Identify the **highest test seams** (prefer existing seams over new ones; fewer seams is better). Confirm seams with the user when introducing new ones.
3. Write the spec (default: `docs/tasks/<id>-<slug>.md`) using this template:

```markdown
## Problem Statement

<User-facing problem in 1–3 sentences.>

## Solution

<Intended outcome from the user's perspective.>

## Target Files (Allow-List)

- `<path>`

## Implementation Decisions

- <module boundaries, contracts, schema/state shapes, and ADRs respected>

## Testing Seams & Acceptance Criteria

- [ ] <observable external behavior at the chosen seam>
- [ ] <edge case behavior>

## Verification Commands

```bash
<exact test, lint, typecheck, or build command>
```

## Out of Scope

- <explicit exclusions>
```

## Done Bar

- Every decision already settled in chat appears in the spec with zero silent assumptions.
- Every acceptance criterion describes observable external behavior testable at the declared seam.
- Only the spec file is written; production code remains untouched.
