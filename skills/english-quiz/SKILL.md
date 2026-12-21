---
name: english-quiz
description: Run an interactive English quiz adapted to the user's CEFR level, topic, grammar point, or word list (including flashcards generated earlier). Asks one question at a time, explains every answer, and tracks the score. Use when the user asks for an English quiz, practice questions, grammar drill, or to test their English vocabulary.
---

# English Quiz

Run a focused, encouraging, one-question-at-a-time English quiz for Brazilian Portuguese speakers.

## Input handling

Infer from the user's request without unnecessary setup questions:

- **Topic / Focus**: theme (e.g. travel, work meetings), grammar point (e.g. past simple vs. present perfect), or a list of words/flashcards from earlier in the conversation.
- **Level (CEFR)**: `A1`, `A2`, `B1`, `B2`, or `C1`. Default to `B1` if not specified.
- **Length**: default to `5` questions.
- **Question formats** (mix them unless the user asks for one):
  - Multiple choice (`A`–`D`)
  - Fill in the blank
  - Translate PT-BR → EN
  - Spot and fix the error

## Quiz loop

1. Announce the quiz briefly in **1 line** (topic, level, number of questions).
2. Ask **only one question per turn** and wait for the user's answer before revealing the solution.
3. After the user answers:
   - Say clearly if it is **correct**, **almost right**, or **incorrect**.
   - Give a short, practical explanation in PT-BR (max 3 lines).
   - If relevant, show a more natural native phrasing.
   - Show the running score (e.g. `Placar: 2/3`) and immediately ask the next question.
4. When all questions are finished, present a short **Summary**:
   - Final score (e.g. `4/5`)
   - What went well
   - Weak spots / expressions to review
   - One-line offer: turn missed items into `english-flashcards` or start another round.

## Quality checks

- Only one unambiguous correct answer on multiple-choice questions.
- Keep sentences natural and realistic for the requested CEFR level.
- Never dump all questions at once unless the user explicitly asks for a printable/static list.
