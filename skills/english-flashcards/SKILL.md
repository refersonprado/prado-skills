---
name: english-flashcards
description: Generate interactive, visual English flashcards from a topic, CEFR level, word list, text, song, or article. Prefers creating a rich interactive HTML artifact (flip cards, progress bar, shuffle, Anki .tsv export) with Markdown fallback. Use when the user asks to create English flashcards, vocabulary cards, Anki decks, or study cards for English words and expressions.
---

# English Flashcards

Turn any topic, word list, article, song lyric, or text into concise, interactive English flashcards for Brazilian Portuguese speakers.

## Input handling

Infer from the user's request (do not ask unnecessary questions unless the input is completely empty):

- **Source / Topic**: a theme (e.g. travel, work meetings, daily routine), a pasted text/lyric, or a list of words/expressions.
- **Level (CEFR)**: `A1`, `A2`, `B1`, `B2`, or `C1`. Default to `B1` if not specified.
- **Count**: default to `10` cards when a topic is given; when the user provides a word list, make one card per item.
- **Output mode**:
  - **Interactive HTML artifact (default when the environment supports HTML/Generative UI artifacts)**: create a self-contained `.html` deck with:
    - 3D flip animation, next/previous navigation, shuffle, and keyboard shortcuts (`Space` to flip, arrows to navigate).
    - **Visual status dots** showing every card's state at a glance (unanswered / `Acertei` / `Revisar`), clickable to jump to any card, plus a status badge on the active card.
    - **Native English audio**: select the best available `en-US`/`en-GB` voice from `speechSynthesis.getVoices()` (prioritizing `natural`/`neural`/`enhanced`/`Google US English` voices). Never block playback if no matching voice is listed — fall back to `utterance.lang = "en-US"` with a subtle inline note, and call `speechSynthesis.resume()` with a short delay after `cancel()`. Allow listening to both the word and the example sentence.
    - **Completion summary screen**: once every card in the round is marked, automatically show the score (`X / N`), a celebratory message if 100%, specific improvement tips per card marked **Revisar** (or next-step practice tips if 100%), a **"Revisar pendentes (X)"** button that starts a focused round with *only* those cards, and a **"Recomeçar deck completo"** button.
    - One-click **Anki `.tsv` download** button.
    - Clean, responsive layout compatible with both light and dark themes.
  - **Markdown fallback**: if the user explicitly asks for plain text/Markdown or the environment does not support HTML artifacts, render the cards cleanly in chat.
  - **Anki `.tsv` export**: whenever the user requests Anki/TSV/CSV, also write a UTF-8 `.tsv` file (3 columns: `Front`, `Back` with `<br>`, `Tags`).

## Card structure

Keep every card focused on **one** word, expression, or phrasal verb. Use natural, everyday English — never stiff dictionary definitions.

- **Front**:
  - Word or expression + category (`phrasal verb`, `noun`, `verb`, `adjective`, `idiom`, `expression`)
  - Optional short context cue if the word has multiple meanings
- **Back**:
  - **Meaning (PT-BR)**: short, natural translation
  - **Example**: one natural English sentence at the user's level + PT-BR translation
  - **Pronunciation**: simple IPA (e.g. `/ˈfɪɡ.jər aʊt/`)
  - **Note (optional)**: include only when genuinely helpful — e.g. false cognate alert (*actually* ≠ atualmente), formal vs. casual usage, common preposition, or 1–2 common synonyms.
  - **Tip (for summary screen)**: one short actionable sentence on how to practice or avoid mistakes with this card.

## Workflow

1. Select high-utility vocabulary from the topic or source (skip overly trivial words unless the level is `A1`).
2. Build the deck following the card structure above.
3. Generate the interactive HTML artifact (or Markdown fallback if requested/unsupported).
4. If Anki `.tsv` was requested, write the `.tsv` file escaping tabs/newlines and explain Anki import settings (`File → Import`, separator `Tab`, allow HTML in fields).
5. End with a short 1-line offer (e.g. add more cards or test these words with `english-quiz`).

## Optional history integration (`english-history`)

- If the user asks to review due/overdue cards, load items with `next_review <= today` from `english-history.json` (via `english-history`).
- In the HTML summary screen, include a small **"Copiar p/ histórico"** button that copies a compact JSON payload of the round's results (`know` / `review` per word + score) so the user can easily paste it into chat to update `english-history.json`.

## Quality checks

- Every English example sentence must sound natural to a native speaker and match the requested level.
- Translations in PT-BR must be natural Brazilian Portuguese, not literal word-for-word translations.
- No duplicate words or redundant near-identical cards in the same deck.
