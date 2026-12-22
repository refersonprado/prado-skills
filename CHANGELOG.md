# Changelog

All notable changes to this project will be documented in this file.

## [0.1.0] - 2026-12-22

### Added
- **`lesson`**: Visual editorial lesson skill with fixed template (`templates/lesson.html`), whiteboard-style SVG flowcharts, tinted eyebrow narrative sections, inline code pills, GitHub Dark IDE code blocks with line numbers and offline syntax highlighting, mobile-friendly code wrapping, and an interactive quick check.
- **`flashcards`**: Universal interactive flashcard deck skill (`templates/deck.html`) with 3D flip animation, thin status progress segments, review-only queue, completion summary screen, optional language audio (`lang`), Anki `.tsv` export, and auto-copy to `study-history`.
- **`quiz`**: Universal interactive quiz skill (`templates/quiz.html`) with instant feedback, score tracking, retry-missed mode, optional language audio (`lang`), and auto-copy to `study-history`.
- **`study-history`**: Standalone spaced-repetition study history skill (`study-history.json`, `references/schema.md`, `templates/dashboard.html`) with retroactive due/overdue sorting and subject filter pills.
- **`conversation-practice`**: Roleplay conversation skill for practicing any target language with inline or end-of-session corrections and wrap-up summaries.
- Cross-platform installers: `scripts/install.sh` (Bash / WSL / macOS / Linux) and `scripts/install.ps1` (Windows PowerShell).
- `.gitattributes` to enforce `LF` line endings on `*.sh` and `CRLF` on `*.ps1`.
- GitHub Actions workflow (`.github/workflows/validate.yml`) to validate skill structure, frontmatter, installer script, and HTML template placeholders.
- Bilingual documentation (`README.md`, `README.pt-BR.md`), `AGENTS.md`, `CONTRIBUTING.md`, and MIT `LICENSE`.
