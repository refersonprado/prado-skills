# docs-adr

Creates concise Architecture Decision Records (ADRs) and updates `docs/architecture.md` when a structural technical choice is made.

## What It Produces

- Sequential ADR file in `docs/adr/NNNN-<slug>.md`
- Context, concrete decision, alternatives considered, and tradeoffs
- Targeted updates to `docs/architecture.md` when topology changes

## Prerequisites

None.

## Example Prompt

```text
Use docs-adr to document why we chose PostgreSQL over MongoDB for order storage.
```
