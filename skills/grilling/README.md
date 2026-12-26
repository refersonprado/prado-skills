# grilling

Model-invoked interviewing skill that walks a **design tree** in **frontier rounds** — separating facts the agent must look up from decisions only the user can make.

## Pattern Highlights

- Asks the entire unsettled frontier in one numbered round (`❓ Q1` / `➡️ recommendation`)
- Every question is phrased so `"yes"` accepts the recommendation
- Looks up codebase facts directly instead of asking the user
- Ends only when the frontier is empty and shared understanding is confirmed

## Prerequisites

None.

## Example Prompt

```text
Grill me on this caching design before I write any code.
```
