---
name: docs-adr
description: Draft or update concise Architecture Decision Records (ADRs) and high-level architecture docs when making structural technical decisions. Use when choosing a library, changing data models, altering boundaries, or documenting tradeoffs.
---

# Docs & ADR

Record *why* a significant technical decision was made so future developers and AI agents do not undo it blindly.

## Steps

1. Identify the scope:
   - Use an **ADR** (`docs/adr/NNNN-<slug>.md`) for a specific decision with tradeoffs.
   - Update `docs/architecture.md` only when components, data flow, or external integrations change.
2. Check existing files in `docs/adr/` to pick the next sequential 4-digit number (e.g., `0002-...`).
3. Write the ADR concisely using this structure:
   - **Status**: `Proposed`, `Accepted`, or `Superseded by ADR-XXXX`
   - **Date**: `YYYY-MM-DD`
   - **Context**: problem, constraint, or trigger.
   - **Decision**: concrete choice made.
   - **Alternatives Considered**: briefly note rejected/deferred options and why.
   - **Consequences**: positive outcomes and negative tradeoffs/risks.
4. Update `docs/architecture.md` diagram/table only if the system topology actually changed.

## Completion Criteria

- ADR number does not collide with existing files.
- Decision, rejected alternatives, and tradeoffs are clearly stated without fluff.
