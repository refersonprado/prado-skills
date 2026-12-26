---
name: create-agent
description: Design a focused, tool-agnostic AI subagent role profile defining its mission, recommended model tier, write scope, allowed tools, workflow checklist, and guardrails. Use when automating recurring engineering roles across Claude Code, Antigravity, Codex, or Gemini CLI.
---

# Create Agent

Create a reusable, least-privilege subagent profile instead of relying on ad-hoc prompts.

## Steps

1. Define the agent's single responsibility (e.g., `test-writer`, `security-auditor`, `migration-planner`).
2. Choose the **minimum viable model tier**:
   - **High-reasoning**: ambiguous planning, architecture, complex debugging.
   - **Fast / balanced**: scoped implementation, tests, docs, structured checks.
3. Specify strict boundaries:
   - **Write scope**: read-only by default, or explicit path allow-list.
   - **Tools / commands**: only what the role needs.
4. Write the profile markdown file (e.g., `agents/<name>.md`) containing:
   - Header metadata (recommended model tier, write scope)
   - `## Mission`
   - `## Checklist` (concrete steps)
   - `## Output Format` (exact structure returned to the orchestrator/user)
   - `## Guardrails` (explicit "never do" rules and escalation condition)
5. Optionally show how to wire it into the user's target tool (e.g., `.claude/agents/<name>.md` for Claude Code or prompt template for other CLIs).

## Completion Criteria

- Profile enforces least privilege (read-only when possible) and specifies a model tier.
- Output format is concrete enough for another agent or human to consume directly.
- Escalation rule prevents infinite retry loops.
