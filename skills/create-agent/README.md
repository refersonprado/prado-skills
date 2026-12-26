# create-agent

Meta-skill for designing reusable, least-privilege AI subagent profiles with clear model tiering, write scope, checklists, and guardrails.

## What It Produces

- A portable role profile (`agents/<name>.md`)
- Recommended model tier (expensive vs. fast/cheap)
- Write scope, structured output format, and escalation rules
- Optional wiring guidance for Claude Code, Antigravity, Codex, or Gemini CLI

## Prerequisites

None.

## Example Prompt

```text
Use create-agent to create a read-only security-auditor subagent for Node.js APIs.
```
