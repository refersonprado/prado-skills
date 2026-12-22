<p align="center"><img src="docs/assets/banner.jpg" alt="prado-skills: atomic AI agent skills for learning & everyday life" width="100%"></p>

<p align="center">
  <a href="README.pt-BR.md"><strong>Português (BR)</strong></a> ·
  <a href="LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/license-MIT-8A6A3F?style=flat-square&labelColor=1B2632"></a>
  <img alt="Skills" src="https://img.shields.io/badge/skills-5-2F8A5B?style=flat-square&labelColor=1B2632">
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
