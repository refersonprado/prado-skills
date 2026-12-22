---
name: quiz
description: Run an interactive, visual quiz for any subject (languages, programming, certifications, exams, history, etc.) adapted to the user's level, topic, or previous flashcards. Uses a fixed HTML template (instant feedback, thin progress segments, optional native audio, score tracking, retry missed questions, copy-to-history) with chat fallback. Use when the user asks for a quiz, practice questions, drill, or to test their knowledge on any topic.
---

# Quiz

Run a focused, encouraging interactive quiz for **any subject** (languages, programming, cloud certifications, exams, science, history, etc.).

## Input handling

Infer from the user's request without unnecessary setup questions:

- **Subject**: e.g. `English`, `Python`, `AWS`, `SQL`, `História`.
- **Topic / Focus**: theme, grammar/technical point, or items from flashcards generated earlier in the conversation.
- **Level**: optional (e.g. `A1`–`C1` for languages, `Iniciante`–`Avançado` for other subjects).
- **Length**: default to `5` questions.
- **Language / Audio (`lang`)**:
  - Set `lang` (e.g. `"en-US"`, `"es-ES"`) **only** for spoken/foreign language quizzes so the optional `🔊 Ouvir` button appears for questions that have `speakText`.
  - Omit `lang` (or set `null`) for non-language subjects so audio stays hidden.
- **Question formats** (mix them unless the user asks for one):
  - Multiple choice (`A`–`D`)
  - Fill in the blank
  - Translation / concept matching
  - Spot the error (code, grammar, or factual bug)
- **Output mode**:
  - **Interactive HTML artifact (default when the environment supports HTML/Generative UI artifacts)**: **always** start from [templates/quiz.html](templates/quiz.html) and replace only `__QUIZ_JSON__` with:
    ```json
    {
      "title": "Quiz · Docker",
      "subject": "docker",
      "topic": "Comandos essenciais",
      "level": "Iniciante",
      "lang": null,
      "questions": [
        {
          "type": "Múltipla escolha",
          "prompt": "Qual comando lista todos os containers (inclusive os parados)?",
          "speakText": null,
          "options": ["docker ps", "docker ps -a", "docker list", "docker images"],
          "correct": 1,
          "explanation": "A flag -a (all) inclui containers parados, não apenas os em execução.",
          "natural": "docker ps -a",
          "reviewTag": "docker ps -a",
          "item": "docker ps -a"
        }
      ]
    }
    ```
    Do not redesign the layout from scratch so every quiz keeps the exact same UI, thin progress segments, optional voice button, instant PT-BR feedback, summary screen, retry-missed mode, and **Copiar p/ histórico** button.
  - **Chat fallback**: if the user asks for text-only/chat mode or the environment does not support HTML artifacts, run the quiz in chat asking **one question per turn**, waiting for the answer before explaining and showing the next question.

## Optional history integration (`study-history`)

- Completely optional: `quiz` works standalone even if `study-history` is not installed.
- If the user asks to be quizzed on due/overdue items, load items with `next_review <= today` from `study-history.json` (via `study-history`).
- The HTML summary screen includes a **"Copiar p/ histórico"** button that copies a compact JSON payload ready to paste into chat.

## Quality checks

- Only one unambiguous correct answer on multiple-choice questions.
- Explanations in PT-BR must be concise and practical (max 3 lines).
- Keep questions realistic and well-calibrated to the requested level.
