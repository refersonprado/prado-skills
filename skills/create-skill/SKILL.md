---
name: create-skill
description: Create a new atomic, tool-agnostic AI agent skill following the open SKILL.md standard with YAML frontmatter, concise step-by-step instructions, completion criteria, and a human-readable README.md. Use whenever a workflow is repeated and should be standardized.
---

# Create Skill

Turn a repeated workflow into a reusable, atomic skill compatible with Antigravity, Claude Code, Codex, and Gemini CLI.

## Steps

1. Confirm the skill has **one clear job** (if it does multiple unrelated jobs, split it).
2. Choose a short kebab-case `<name>` (e.g., `api-debugger`, `migration-checker`).
3. Create `skills/<name>/SKILL.md` with valid YAML frontmatter:
   - `name`: must exactly match the directory name `<name>`.
   - `description`: crisp summary of *what* it does and *when* to trigger it.
   - Body sections: `# Title`, short overview, `## Steps` (concise, actionable), and `## Completion Criteria`.
4. Put long references, schemas, or templates in separate files inside `skills/<name>/` and link them from `SKILL.md`.
5. Create `skills/<name>/README.md` with overview, what it produces, prerequisites, and an example prompt.
6. Verify frontmatter matches repository rules and remind the user to update any index/README tables if inside a skills repo.

## Completion Criteria

- `skills/<name>/SKILL.md` and `skills/<name>/README.md` both exist.
- Frontmatter `name` matches folder name and `description` is clear and specific.
- Instructions are concise, tool-agnostic, and free of hardcoded secrets or private URLs.
