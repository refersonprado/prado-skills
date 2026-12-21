# prado-skills

<p align="center">
  <a href="README.pt-BR.md"><strong>Português (BR)</strong></a> ·
  <a href="LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/license-MIT-8A6A3F?style=flat-square&labelColor=1B2632"></a>
  <img alt="Skills" src="https://img.shields.io/badge/skills-2-2F8A5B?style=flat-square&labelColor=1B2632">
</p>

**Atomic AI agent skills for everyday use, learning, and productivity.**
Each skill does one job well — install only what you need, reuse across projects, and customize it your way.

## Skills

| Skill | Job | Example |
|---|---|---|
| **English & Languages** | | |
| [`english-flashcards`](skills/english-flashcards) | Turns topics, texts, or word lists into English flashcards (Markdown or Anki-ready `.tsv`). | `Create 10 B1 English flashcards about travel` |
| [`english-quiz`](skills/english-quiz) | Runs an interactive one-question-at-a-time English quiz with feedback, score, and review summary. | `Run a B1 English quiz about travel` |

Each skill folder includes its own `README.md` with usage examples and details.

## Install

### Using the terminal

```sh
git clone https://github.com/refersonprado/prado-skills.git && cd prado-skills
scripts/install.sh                      # install all skills
scripts/install.sh english-flashcards   # or only the ones you want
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
│       └── README.md    # Usage and examples for humans
├── scripts/
│   └── install.sh       # Installer (all or selective)
├── AGENTS.md            # Installation and maintenance guide for agents
├── CONTRIBUTING.md      # How to add a new skill
├── README.md            # English documentation
└── README.pt-BR.md      # Portuguese documentation
```

## License

[MIT](LICENSE)
