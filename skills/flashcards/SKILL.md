---
name: flashcards
description: Generate interactive, visual flashcards for any subject (languages, programming, certifications, exams, history, etc.) from a topic, level, word list, text, song, or article. Uses a fixed HTML template (flip cards, thin progress bar, optional native audio, review queue, shuffle, Anki .tsv export, copy-to-history) with Markdown fallback. Use when the user asks to create flashcards, study cards, or Anki decks on any topic.
---

# Flashcards

Turn any topic, list, article, text, or concept into concise, interactive flashcards for **any subject** (languages like English/Spanish, programming, cloud certs, exams, science, etc.).

## Input handling

Infer from the user's request (do not ask unnecessary questions unless the input is completely empty):

- **Subject**: e.g. `English`, `Python`, `AWS`, `História`, `SQL`.
- **Source / Topic**: a theme, pasted text/notes, song lyric, or list of terms/concepts.
- **Level**: optional (e.g. `A1`–`C1` for languages, `Iniciante`–`Avançado` for other subjects).
- **Count**: default to `10` cards when a topic is given; when the user provides a list, make one card per item.
- **Language / Audio (`lang`)**:
  - Set `lang` (e.g. `"en-US"`, `"es-ES"`, `"fr-FR"`) **only** when practicing a spoken/foreign language so the audio buttons appear automatically with the best matching voice.
  - Omit `lang` (or set `null`) for non-language subjects (programming, math, certifications, etc.) so audio controls stay cleanly hidden.
- **Output mode**:
  - **Interactive HTML artifact (default when the environment supports HTML/Generative UI artifacts)**: **always** start from [templates/deck.html](templates/deck.html) and replace only `__DECK_JSON__` with:
    ```json
    {
      "title": "B1 · Dia a dia",
      "subject": "english",
      "topic": "Dia a dia",
      "level": "B1",
      "lang": "en-US",
      "cards": [
        {
          "front": "figure out",
          "category": "phrasal verb",
          "ipa": "/ˈfɪɡ.jər aʊt/",
          "back": "entender, descobrir, resolver",
          "example": "I finally figured out why my laptop was so slow.",
          "translation": "Finalmente descobri por que meu notebook estava tão lento.",
          "note": "Dica opcional (ex.: falso cognato, pegadinha de prova, uso formal/informal).",
          "tip": "Dica curta de melhoria exibida no resumo caso o card vá para revisão.",
          "tags": "english b1 daily"
        }
      ]
    }
    ```
    Do not redesign the layout from scratch so every deck keeps the exact same UI, thin progress segments, optional native voice picker, review queue, summary screen, **Copiar p/ histórico** button, and Anki `.tsv` export.
  - **Markdown fallback**: if the user explicitly asks for plain text/Markdown or the environment does not support HTML artifacts, render the cards cleanly in chat.
  - **Anki `.tsv` export**: whenever the user requests Anki/TSV/CSV, also write a UTF-8 `.tsv` file (3 columns: `Front`, `Back` with `<br>`, `Tags`).

## Card guidelines

- Keep every card focused on **one** concept, term, command, or expression.
- For **languages**: include natural example sentences, PT-BR translations, optional `ipa`, and notes like false cognates or register (formal/casual).
- For **technical / general subjects**: keep `front` as a clear term/question, `back` as a crisp answer, `example` as a tiny code snippet or real-world scenario (no `ipa`/`translation`/`lang` needed), and `note` for common gotchas.

## Workflow

1. Select high-utility concepts or vocabulary from the topic or source.
2. Build the JSON deck using the fields above.
3. Inject `__DECK_JSON__` into [templates/deck.html](templates/deck.html) (or render Markdown if requested/unsupported).
4. If Anki `.tsv` was requested, write the `.tsv` file escaping tabs/newlines and explain Anki import settings (`File → Import`, separator `Tab`, allow HTML in fields).
5. End with a short 1-line offer (e.g. add more cards or test these items with `quiz`).

## Optional history integration (`study-history`)

- Completely optional: `flashcards` works standalone even if `study-history` is not installed.
- If the user asks to review due/overdue cards, load items with `next_review <= today` from `study-history.json` (via `study-history`).
- The HTML summary screen includes a **"Copiar p/ histórico"** button that copies a compact JSON payload ready to paste into chat.
