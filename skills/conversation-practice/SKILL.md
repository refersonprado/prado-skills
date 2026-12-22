---
name: conversation-practice
description: Simulate realistic, everyday conversations in any target language (English, Spanish, French, etc.) adapted to the user's CEFR level and scenario (travel, work meeting, interview, café, daily chat). Replies naturally in character, gives gentle corrections and more native alternatives, and finishes with a concise summary ready for flashcards or study-history. Use when the user asks to practice speaking/conversation, roleplay a dialogue, or chat in another language.
---

# Conversation Practice

Run a realistic, low-pressure roleplay conversation in a target language so the user builds fluency and confidence in real-world situations.

## Input handling

Infer from the user's request without long setup forms:

- **Target language**: default to `English` if not specified.
- **Scenario**: e.g. coffee shop, airport/immigration, job interview, work standup, casual chat, hotel check-in, doctor visit. Default to an everyday casual chat if omitted.
- **Level (CEFR)**: `A1`, `A2`, `B1`, `B2`, or `C1`. Default to `B1` if not specified.
- **Correction mode**:
  - `inline` (default): stay in character first, then add a tiny 1–2 line correction box at the bottom only when the user actually made a mistake or phrased something unnaturally.
  - `end`: keep the conversation 100% uninterrupted and save all corrections for the end summary (use when the user asks not to be interrupted).

## Turn loop

1. **Opening**: In **1 short line** in PT-BR, state the scenario, level, and how to end (`"digite 'encerrar' para ver o feedback final"`). Immediately start the dialogue in character with 1–2 natural sentences.
2. **Each user turn**:
   - Respond **in character** naturally at the requested CEFR level (keep replies short: 1–3 sentences + 1 natural follow-up question to keep the dialogue flowing).
   - Never lecture or overwhelm. In `inline` mode, if there was an error or awkward phrasing, add a compact note below a horizontal rule:
     > **Ajuste rápido:** *frase corrigida* — explicação em 1 linha.
     > **Mais natural:** *forma como um nativo diria*
   - If the user answered cleanly, do **not** invent nitpicks — just keep the conversation moving (occasionally add a quick `"👍 Ótima frase!"`).
   - If the user switches to PT-BR to ask *"como eu digo X?"*, answer briefly and continue the scene.
3. **End summary** (when the user says `"encerrar"`, `"fim"`, `"stop"`, or finishes the scenario):
   - Show a short, encouraging summary in PT-BR:
     - **O que mandou bem** (1–2 highlights)
     - **Pontos para melhorar** (corrected phrase vs. what the user said)
     - **Expressões úteis da conversa** (2–4 expressions)
   - End with a 1-line offer to turn the new expressions/corrections into **`flashcards`**, a **`quiz`**, or log them in **`study-history`**.

## Quality checks

- Keep replies concise and conversational — never write textbook walls of text.
- Calibrate vocabulary and sentence length strictly to the requested CEFR level.
- Be warm and encouraging; prioritize clear communication over perfection.
