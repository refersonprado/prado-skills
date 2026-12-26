---
name: create-skill
description: Author a new atomic, tool-agnostic SKILL.md and README.md following writing-for-agents principles.
disable-model-invocation: true
---

# Create Skill

Distill a repeated workflow into one **atomic**, portable skill compatible with Antigravity, Claude Code, Codex, and Gemini CLI.

## Authoring Rules

1. **One job per skill**: split whenever distinct trigger words or sequences emerge.
2. **Choose invocation mode intentionally**:
   - **Model-invoked** (omit `disable-model-invocation`): permanent context cost; use only when agents must discover it autonomously or other skills invoke it.
   - **User-invoked** (`disable-model-invocation: true`): zero context cost; use for manual workflows with a one-line human-facing `description`.
3. **Write high-signal instructions**:
   - Phrase targets **positively** (reserve negations strictly for hard safety guardrails).
   - Anchor recurring concepts with compact **leading words** (*allow-list*, *frontier*, *ground-truth diff*, *tight loop*).
   - Prune **no-ops** (delete instructions models already follow by default).
   - End with a **checkable, exhaustive Done Bar**.
4. **Disclose progressively**: keep `SKILL.md` tight; link long formats, schemas, or templates as sibling files inside `skills/<name>/`.
5. **Pair files**: create both `skills/<name>/SKILL.md` (`name` matching folder name) and `skills/<name>/README.md` (overview, prerequisites, example prompt).

## Done Bar

- `skills/<name>/SKILL.md` and `skills/<name>/README.md` exist with matching `name` and valid YAML frontmatter.
- Invocation mode (`model-invoked` vs. `disable-model-invocation: true`) is justified.
- Zero hardcoded secrets, private URLs, or no-op filler sentences remain.
