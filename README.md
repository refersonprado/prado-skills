# prado-skills

<p align="center">
  <a href="README.pt-BR.md"><strong>Português (BR)</strong></a> ·
  <a href="LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/license-MIT-8A6A3F?style=flat-square&labelColor=1B2632"></a>
  <img alt="Skills" src="https://img.shields.io/badge/skills-3-2F8A5B?style=flat-square&labelColor=1B2632">
</p>

**Atomic AI agent skills for learning, everyday use, and productivity.**
Each skill does one job well — install only what you need, reuse across projects, and customize it your way.

## Skills

| Skill | Job | Example |
|---|---|---|
| **Learning & Study** | | |
| [`flashcards`](skills/flashcards) | Generates visual, interactive flashcards for **any subject** (fixed HTML template, optional language audio, and Anki `.tsv`). | `Create 10 B1 English flashcards about travel` |
| [`quiz`](skills/quiz) | Runs a visual, interactive quiz for **any subject** (fixed HTML template, instant feedback, score, and retry missed items). | `Run a beginner quiz about Docker` |
| [`study-history`](skills/study-history) | Tracks study history in `study-history.json` with spaced-repetition due dates and a subject-filtered dashboard. | `What do I need to review today?` |

> Every skill works standalone (`study-history` does not require the others), and they connect cleanly through `study-history.json`.

Each skill folder includes its own `README.md` with usage examples and details.

## Install

### Using the terminal

```sh
git clone https://github.com/refersonprado/prado-skills.git && cd prado-skills
scripts/install.sh              # install all skills
scripts/install.sh flashcards   # or only the ones you want
```

By default, skills are copied into `~/.claude/skills` (override with `SKILLS_DIR`).

Examples for other agents:

```sh
SKILLS_DIR=~/.agents/skills scripts/install.sh
SKILLS_DIR=.agent/skills scripts/install.sh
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
│   └── install.sh       # Installer (all or selective)
├── AGENTS.md            # Installation and maintenance guide for agents
├── CONTRIBUTING.md      # How to add a new skill
├── README.md            # English documentation
└── README.pt-BR.md      # Portuguese documentation
```

## License

[MIT](LICENSE)
