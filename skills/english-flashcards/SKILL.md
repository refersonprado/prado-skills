---
name: english-flashcards
description: Generate practical English flashcards from a topic, CEFR level, word list, text, song, or article. Outputs clean study cards in chat and optional Anki-ready CSV/TSV files. Use when the user asks to create English flashcards, vocabulary cards, Anki decks, or study cards for English words and expressions.
---

# English Flashcards

Turn any topic, word list, article, song lyric, or text into concise, high-value English flashcards for Brazilian Portuguese speakers.

## Input handling

Infer from the user's request (do not ask unnecessary questions unless the input is completely empty):

- **Source / Topic**: a theme (e.g. travel, work meetings, daily routine), a pasted text/lyric, or a list of words/expressions.
- **Level (CEFR)**: `A1`, `A2`, `B1`, `B2`, or `C1`. Default to `B1` if not specified.
- **Count**: default to `10` cards when a topic is given; when the user provides a word list, make one card per item.
- **Format**:
  - `markdown` (default): clean cards directly in the chat.
  - `anki`: semicolon/tab-separated (`TSV`) file ready for Anki import (`front`, `back`, `tags`), plus a short preview in chat.

## Card structure

Keep every card focused on **one** word, expression, or phrasal verb. Use natural, everyday English — never stiff dictionary definitions.

- **Front**:
  - Word or expression in bold + category (`phrasal verb`, `noun`, `verb`, `adjective`, `idiom`, `expression`)
  - Optional short context cue if the word has multiple meanings
- **Back**:
  - **Meaning (PT-BR)**: short, natural translation
  - **Example**: one natural English sentence at the user's level + PT-BR translation
  - **Pronunciation**: simple IPA (e.g. `/ˈfiː.ɡjʊər aʊt/`)
  - **Note (optional)**: include only when genuinely helpful — e.g. false cognate alert (*actually* ≠ atualmente), formal vs. casual usage, common preposition, or 1–2 common synonyms.

## Workflow

1. Select high-utility vocabulary from the topic or source (skip overly trivial words unless the level is `A1`).
2. Generate each card following the structure above.
3. If the user asked for **Anki** (or CSV/TSV export):
   - Write a UTF-8 `.tsv` file (tab-separated, no header needed unless requested) with 3 columns: `Front`, `Back` (using `<br>` for clean line breaks inside Anki), and `Tags` (space-separated, e.g. `english b1 travel`).
   - Escape any literal tabs or newlines inside fields.
   - Briefly explain Anki import settings: `File → Import`, separator `Tab`, allow HTML in fields.
4. End with a short offer (1 line): e.g., generate more cards on the same theme, export to Anki `.tsv`, or run a quick quiz with the words.

## Quality checks

- Every English example sentence must sound natural to a native speaker and match the requested level.
- Translations in PT-BR must be natural Brazilian Portuguese, not literal word-for-word translations.
- No duplicate words or redundant near-identical cards in the same deck.
