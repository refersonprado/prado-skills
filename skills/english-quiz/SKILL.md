---
name: english-quiz
description: Run an interactive, visual English quiz adapted to the user's CEFR level, topic, grammar point, or word list (including flashcards generated earlier). Prefers creating a rich interactive HTML artifact with instant feedback, score tracking, and review summary, with chat-based one-question-at-a-time fallback. Use when the user asks for an English quiz, practice questions, grammar drill, or to test their English vocabulary.
---

# English Quiz

Run a focused, encouraging English quiz for Brazilian Portuguese speakers.

## Input handling

Infer from the user's request without unnecessary setup questions:

- **Topic / Focus**: theme (e.g. travel, work meetings), grammar point (e.g. past simple vs. present perfect), or a list of words/flashcards from earlier in the conversation.
- **Level (CEFR)**: `A1`, `A2`, `B1`, `B2`, or `C1`. Default to `B1` if not specified.
- **Length**: default to `5` questions.
- **Question formats** (mix them unless the user asks for one):
  - Multiple choice (`A`–`D`)
  - Fill in the blank (with clickable options or input)
  - Translate PT-BR → EN
  - Spot and fix the error
- **Output mode**:
  - **Interactive HTML artifact (default when the environment supports HTML/Generative UI artifacts)**: **always** start from [templates/quiz.html](templates/quiz.html) and replace only `__QUIZ_JSON__` with `{ title, level, topic, questions: [{ type, prompt, speakText, options, correct, explanation, natural, reviewTag, word }] }`. Do not redesign the layout from scratch so every quiz keeps the exact same UI, thin progress segments, native English voice button, instant PT-BR feedback, summary screen, retry-missed mode, and **Copiar p/ histórico** button.
  - **Chat fallback**: if the user asks for text-only/chat mode or the environment does not support HTML artifacts, run the quiz in chat asking **one question per turn**, waiting for the answer before explaining and showing the next question.

## Optional history integration (`english-history`)

- If the user asks to be quizzed on due/overdue words, load items with `next_review <= today` from `english-history.json` (via `english-history`).
- In the HTML summary screen, include a small **"Copiar p/ histórico"** button that copies a compact JSON payload of the quiz results (`correct` / `missed` per word + score) so the user can paste it into chat to update `english-history.json`.

## Quality checks

- Only one unambiguous correct answer on multiple-choice questions.
- Explanations in PT-BR must be concise and practical (max 3 lines).
- Keep sentences natural and realistic for the requested CEFR level.
- At the end of a chat quiz, show final score, weak spots, and offer to turn missed items into `english-flashcards`.
