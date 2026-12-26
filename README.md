<p align="center"><img src="docs/assets/banner.jpg" alt="prado-skills: atomic AI agent skills for learning & everyday life" width="100%"></p>

<p align="center">
  <a href="README.pt-BR.md"><strong>Português (BR)</strong></a> ·
  <a href="LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/license-MIT-8A6A3F?style=flat-square&labelColor=1B2632"></a>
  <img alt="Skills" src="https://img.shields.io/badge/skills-15-2F8A5B?style=flat-square&labelColor=1B2632">
  <a href="CHANGELOG.md"><img alt="Release" src="https://img.shields.io/badge/release-v0.1.0-5B4CE2?style=flat-square&labelColor=1B2632"></a>
</p>

**Atomic AI agent skills for learning, everyday use, and productivity.**
Each skill does one job well — install only what you need, reuse across projects, and customize it your way.

<p align="center"><img src="docs/assets/hld-en.svg" alt="How the 5 prado-skills connect" width="760"></p>

## Skills

| Skill | Job | Example |
|---|---|---|
| **Learning & Study** | | |
| [`lesson`](skills/lesson) | Explains **any subject** simply in a visual HTML artifact (fixed template with diagram/image, analogy, examples, and quick check). | `Explain what an API is in simple terms` |
| [`flashcards`](skills/flashcards) | Generates visual, interactive flashcards for **any subject** (fixed HTML template, optional language audio, and Anki `.tsv`). | `Create 10 B1 English flashcards about travel` |
| [`quiz`](skills/quiz) | Runs a visual, interactive quiz for **any subject** (fixed HTML template, instant feedback, score, and retry missed items). | `Run a beginner quiz about Docker` |
| [`study-history`](skills/study-history) | Tracks study history in `study-history.json` with spaced-repetition due dates and a subject-filtered dashboard. | `What do I need to review today?` |
| **Languages** | | |
| [`conversation-practice`](skills/conversation-practice) | Roleplays realistic conversations in any target language with gentle corrections, native alternatives, and a wrap-up summary. | `Practice B1 English ordering coffee` |
| **Software Engineering** | | |
| [`grill-me`](skills/grill-me) | User-invoked entry point (`disable-model-invocation: true`) that launches `grilling` to stress-test a plan or design. | `/grill-me Stress-test my caching plan` |
| [`grilling`](skills/grilling) | Relentless design-tree interview in frontier rounds (`❓` / `➡️`), separating agent-verified facts from user decisions. | `Grill me on this architecture before coding` |
| [`spec-planner`](skills/spec-planner) | Synthesizes settled chat and codebase into a task spec with testing seams, allow-list, and acceptance criteria. | `Synthesize our chat into a task spec` |
| [`worktree-orchestrator`](skills/worktree-orchestrator) | Splits a task spec into conflict-free parallel subtasks with Git worktree commands and self-contained executor prompts. | `Split docs/tasks/004-billing.md into worktrees` |
| [`code-reviewer`](skills/code-reviewer) | Runs an independent, read-only review of a Git diff against acceptance criteria, security hygiene, edge cases, and tests. | `Review my branch diff against main` |
| [`session-handoff`](skills/session-handoff) | Captures current branch, decisions, and next steps into a concise `STATE.md` (max 60 lines) for seamless resumption. | `Update STATE.md before I switch projects` |
| [`docs-adr`](skills/docs-adr) | Drafts sequential Architecture Decision Records (ADRs) and updates `docs/architecture.md` on structural choices. | `Create an ADR for choosing PostgreSQL` |
| [`pr-writer`](skills/pr-writer) | Generates English Conventional Commit messages and structured PR/MR descriptions grounded in the real Git diff. | `Draft a PR description for this branch` |
| [`create-skill`](skills/create-skill) | Meta-skill that creates a new atomic, tool-agnostic `SKILL.md` + `README.md` from any repeated workflow. | `Turn my migration checklist into a skill` |
| [`create-agent`](skills/create-agent) | Meta-skill that designs a least-privilege subagent role profile with model tiering, scope, checklist, and guardrails. | `Create a read-only security-auditor agent` |

> Every skill works standalone (`study-history` does not require the others), and they connect cleanly through `study-history.json`.

Each skill folder includes its own `README.md` with usage examples and details.

## Install

### Linux / macOS / WSL (Bash)

```sh
git clone https://github.com/refersonprado/prado-skills.git && cd prado-skills
scripts/install.sh              # install all skills
scripts/install.sh flashcards   # or only the ones you want
```

### Windows (PowerShell)

```powershell
git clone https://github.com/refersonprado/prado-skills.git; cd prado-skills
.\scripts\install.ps1              # install all skills
.\scripts\install.ps1 flashcards   # or only the ones you want
```

By default, skills are copied into `~/.claude/skills` (override with `SKILLS_DIR` / `-SkillsDir`).

Examples for other agents:

```sh
SKILLS_DIR=~/.agents/skills scripts/install.sh
```

```powershell
.\scripts\install.ps1 -SkillsDir "$HOME\.agents\skills"
.\scripts\install.ps1 -SkillsDir .agent\skills
```

### Asking your AI agent

```txt
Clone https://github.com/refersonprado/prado-skills and install the skills for me, following its AGENTS.md.
```

## Structure

```text
prado-skills/
├── skills/
│   └── <name>/
│       ├── SKILL.md     # Instructions for the agent
│       ├── README.md    # Usage and examples for humans
│       └── templates/   # Fixed HTML layouts (when applicable)
├── scripts/
│   ├── install.sh       # Installer (Linux / macOS / WSL)
│   └── install.ps1      # Installer (Windows PowerShell)
├── AGENTS.md            # Installation and maintenance guide for agents
├── CONTRIBUTING.md      # How to add a new skill
├── README.md            # English documentation
└── README.pt-BR.md      # Portuguese documentation
```

## License

[MIT](LICENSE)
