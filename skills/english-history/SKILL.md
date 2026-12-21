---
name: english-history
description: Track English study history and spaced-repetition review dates in a local english-history.json file. Shows what is due/overdue today, records flashcard or quiz results, and renders a visual progress dashboard. Use when the user asks about their English study history, progress, streak, overdue cards, or what to review today.
---

# English History

Manage a portable local history file (`english-history.json`) to track studied English words, session scores, and spaced-repetition review dates (`next_review`).

## Storage location

Check in this order (create the file if missing when logging the first session):

1. `./english-history.json` (current workspace, if present)
2. `~/.prado-skills/english-history.json` (default global location)

See [references/schema.md](references/schema.md) for the exact JSON structure.

## Spaced-repetition rules (simple & predictable)

Compute `next_review` relative to today (`YYYY-MM-DD`):

- **New word / Marked `review` / Missed in quiz**:
  - `interval_days = 1`
  - `next_review = today + 1 day`
- **Marked `know` / Correct in quiz**:
  - Advance interval: `1 → 3 → 7 → 14 → 30 → 60` days (if already `>= 60`, keep `60`)
  - `next_review = today + interval_days`

Always keep `last_reviewed = today` and increment `seen` plus `correct` or `review`.

## Workflows

Infer what the user wants from the request:

1. **Log results** (from pasted JSON/summary, flashcards, or a quiz):
   - Read the existing file (or start from the empty template in `references/schema.md`).
   - Upsert each word by normalized lowercase `word` (preserve existing notes/tags if absent in the new input).
   - Recalculate `interval_days` and `next_review`.
   - Append a session entry to `sessions` (`date`, `skill`, `topic`, `level`, `score`, `total`).
   - Save the file and report a short 2–3 line summary (how many items updated, how many due tomorrow).
2. **Due / retroactive review** (e.g. "o que tenho para revisar hoje?", "revisar atrasados"):
   - Filter items where `next_review <= today`.
   - Sort **oldest `next_review` first** (most overdue first), then lowest accuracy.
   - Present the list clearly and offer to launch them directly with `english-flashcards` or `english-quiz`.
3. **Progress dashboard** (e.g. "meu progresso", "histórico de inglês"):
   - When the environment supports HTML/Generative UI artifacts, create a clean, responsive `.html` dashboard showing:
     - Summary cards: **Para revisar hoje**, **Total estudado**, **Taxa de acerto**, **Ofensiva (dias)**
     - Compact list of **Atrasados / Para hoje** (with days overdue badge)
     - Recent **Sessões** log (`date`, `topic`, `score/total`)
   - Fall back to a concise Markdown summary if HTML artifacts are unsupported or requested.

## Quality checks

- Never delete existing items or past sessions unless the user explicitly asks to reset.
- Keep dates strictly in ISO `YYYY-MM-DD` format.
- Keep responses concise and in PT-BR.
