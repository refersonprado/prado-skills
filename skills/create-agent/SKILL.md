---
name: create-agent
description: Design a least-privilege, tool-agnostic subagent profile with model tier, scope, output contract, and escalation rule.
disable-model-invocation: true
---

# Create Agent

Create a reusable role profile (`agents/<name>.md`) instead of repeating ad-hoc delegation prompts.

## Process

1. Define one focused responsibility (e.g., `security-auditor`, `test-writer`, `migration-planner`).
2. Pick the **minimum viable model tier**:
   - **High-reasoning**: ambiguous planning, architecture, gnarly root-cause debugging.
   - **Fast / balanced**: scoped implementation, tests, docs, deterministic checks.
3. Enforce **least privilege**: default to read-only, or declare an explicit path allow-list and allowed commands.
4. Write `agents/<name>.md` with:
   - Metadata header (recommended model tier, write scope)
   - `## Mission` (1–2 sentences)
   - `## Process` (sharp, positive imperative steps)
   - `## Output Contract` (exact structure returned to the orchestrator/user)
   - `## Escalation & Guardrails` (explicit stop condition after repeated failures)
5. Provide brief wiring instructions for the user's target CLI when requested (e.g., `.claude/agents/<name>.md` or session prompt).

## Done Bar

- Profile declares model tier, least-privilege write scope, output contract, and escalation condition.
- Every rule changes default model behavior (zero no-op filler).
