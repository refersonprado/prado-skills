# AGENTS.md

## Installing the skills for someone

```sh
scripts/install.sh                 # install every skill in skills/
scripts/install.sh <name> [...]    # or only specific skills
```

On Windows PowerShell:

```powershell
.\scripts\install.ps1              # install every skill in skills/
.\scripts\install.ps1 <name> [...] # or only specific skills
```

- If the user didn't say which skills they want, ask them (or list what is available in `skills/`).
- By default, the installers copy each skill to `~/.claude/skills/<name>`.
- If the user uses a different agent or wants project-local installation, set `SKILLS_DIR` (or pass `-SkillsDir` in PowerShell), e.g. `SKILLS_DIR=.agent/skills scripts/install.sh` or `.\scripts\install.ps1 -SkillsDir .agent\skills`.
- Check each skill's `README.md` before installing to see if it has any prerequisites. Do not install system packages without asking.
- After installing, tell the user which skills were installed and show the example prompt from each skill's `README.md`.

## Working on the skills

- Keep skills atomic: one clear job per skill.
- Keep `SKILL.md` concise and focused on instructions, steps, and completion criteria. Put long references, templates, or examples in separate files inside the skill directory and link to them from `SKILL.md`.
- Every new skill goes in `skills/<name>/` with at least:
  - `SKILL.md` (with valid YAML frontmatter: `name` and `description`)
  - `README.md` (human-readable overview, usage, prerequisites, and examples)
- When adding a new skill, add a row to the Skills table and update the badge count in both `README.md` and `README.pt-BR.md`.
