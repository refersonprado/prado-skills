---
name: study-history
description: Track study history and spaced-repetition review dates across any subject (languages, programming, certifications, exams, etc.) in a local study-history.json file. Works completely standalone or paired with flashcards and quiz. Shows due/overdue items today, records results, and renders a fixed visual progress dashboard. Use when the user asks about study history, progress, streak, overdue cards, or what to review today.
---

# Study History

Manage a portable local history file (`study-history.json`) to track studied concepts, session scores, and spaced-repetition review dates (`next_review`) across **any subject**.

Works completely **standalone** (manual logging in chat) or paired with `flashcards` and `quiz` via the shared JSON file.

## Storage location

Check in this order (create the file if missing when logging the first session):

1. `./study-history.json` (current workspace, if present)
2. `~/.prado-skills/study-history.json` (default global location)

See [references/schema.md](references/schema.md) for the exact JSON structure.

## Spaced-repetition rules (simple & predictable)

Compute `next_review` relative to today (`YYYY-MM-DD`):

- **New item / Marked `review` / Missed in quiz**:
  - `interval_days = 1`
  - `next_review = today + 1 day`
- **Marked `know` / Correct in quiz**:
  - Advance interval: `1 → 3 → 7 → 14 → 30 → 60` days (cap at `60`)
  - `next_review = today + interval_days`

Always keep `last_reviewed = today` and increment `seen` plus `correct` or `review`.

## Workflows

Infer what the user wants from the request:

1. **Log results** (from manual chat notes, pasted JSON from `flashcards`/`quiz`, or a session just completed):
   - Read the existing file (or start from the empty template in `references/schema.md`).
   - Upsert each item by normalized lowercase `subject + "::" + item` (preserve existing notes/tags if absent in the new input).
   - Recalculate `interval_days` and `next_review`.
   - Append a session entry to `sessions` (`date`, `skill`, `subject`, `topic`, `level`, `score`, `total`).
   - Save the file and report a short 2–3 line summary (how many items updated, how many due tomorrow).
2. **Due / retroactive review** (e.g. "o que tenho para revisar hoje?", "revisar atrasados de inglês"):
   - Optionally filter by `subject` if the user mentions one.
   - Filter items where `next_review <= today`.
   - Sort **oldest `next_review` first** (most overdue first), then lowest accuracy.
   - Present the list clearly and offer to launch them with `flashcards` or `quiz` (if installed).
3. **Progress dashboard** (e.g. "meu progresso", "histórico de estudos"):
   - When the environment supports HTML/Generative UI artifacts, **always** start from [templates/dashboard.html](templates/dashboard.html) and replace only `__HISTORY_JSON__` with `{ title, today, streak, badge, items, sessions }`. Do not redesign the layout from scratch.
   - Fall back to a concise Markdown summary if HTML artifacts are unsupported or requested.

## Quality checks

- Never delete existing items or past sessions unless the user explicitly asks to reset.
- Keep dates strictly in ISO `YYYY-MM-DD` format.
- Keep responses concise and in PT-BR.
