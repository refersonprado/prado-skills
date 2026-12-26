---
name: docs-adr
description: Record structural technical decisions as sequential ADRs and update docs/architecture.md when topology changes. Use when choosing dependencies, changing data models, or altering boundaries.
---

# Docs & ADR

Capture the *why* behind structural choices so future developers and agents keep coherent boundaries.

## Process

1. Check `docs/adr/` and pick the next sequential 4-digit number (e.g., `0002-<slug>.md`).
2. Write the ADR concisely:
   - **Status**: `Proposed`, `Accepted`, or `Superseded by ADR-XXXX`
   - **Date**: `YYYY-MM-DD`
   - **Context**: concrete constraint, problem, or trigger.
   - **Decision**: specific choice made.
   - **Alternatives Considered**: rejected/deferred options and the reason.
   - **Consequences**: positive gains and negative tradeoffs.
3. Update `docs/architecture.md` strictly when components, data flow, or external integrations actually changed.

## Done Bar

- ADR filename uses an unused sequential 4-digit ID.
- Decision, rejected alternatives, and tradeoffs are explicit and brief.
- `docs/architecture.md` reflects only verified topology changes.
