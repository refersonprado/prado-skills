---
name: lesson
description: Explain any topic or concept (tech, languages, science, history, finance, etc.) in an easy, beginner-friendly visual HTML artifact using a fixed template with a real-world hook, simple analogy, visual diagram/image when helpful, practical examples, common pitfalls, and a quick interactive comprehension check. Use when the user asks to learn, understand, or get a simple visual lesson/explanation about any subject.
---

# Lesson

Turn any topic or concept into a **crystal-clear, easy-to-understand visual lesson** — starting from a real-world problem before introducing jargon.

## Input handling

Infer from the user's request (do not ask unnecessary questions unless the topic is empty):

- **Topic**: anything the user wants to understand (e.g. "o que é uma API", "Docker vs VM", "Present Perfect", "juros compostos").
- **Level**: default to `Simples` (zero-jargon friendly); adjust if the user asks for `Intermediário` or `Aprofundado`.
- **Language**: respond in the user's language (default PT-BR), keeping standard technical terms/English examples when helpful.

## Visual diagram / image rules

Whenever a visual genuinely helps understanding, include **one** clean, colorful visual:

- Prefer a crisp, well-proportioned **inline SVG diagram** inside `diagramSvg` (flowcharts, side-by-side comparisons, timelines, layered boxes):
  - Use a generous `viewBox` (e.g. `0 0 640 200`), rounded cards (`rx="12"`), subtle colored header/accent strips or tinted fills (distinct accent hues for each role: e.g. blue `#3b82f6`, purple `#8b5cf6`, emerald `#10b981`, amber `#f59e0b`), crisp arrowheads (`<marker>`), and labeled bidirectional arrows when data goes back and forth.
  - Keep all SVG text `>= 12px` with high contrast against its box fill, and never cram long sentences into boxes (2–4 words per label).
- If the topic is better illustrated with a real image and the environment supports image generation (e.g. `generate_image`), you may generate an illustration and reference it via `imageSrc` (data URI or accessible artifact path).
- If no visual adds real clarity, omit both `diagramSvg` and `imageSrc` so the layout stays clean.

## Output mode

- **Interactive HTML artifact (default when the environment supports HTML/Generative UI artifacts)**: **always** start from [templates/lesson.html](templates/lesson.html) and replace only `__LESSON_JSON__` with:
  ```json
  {
    "title": "O que é uma API?",
    "badge": "Simples",
    "visualLabel": "Como um pedido viaja",
    "hook": "Imagine entrar em um restaurante: você não vai direto até a cozinha pegar sua comida.",
    "summary": "Uma API é o garçom que leva seu pedido até o sistema e traz a resposta pronta.",
    "analogy": {
      "label": "Analogia rápida",
      "text": "Você = app · Garçom = API · Cozinha = servidor/banco de dados."
    },
    "diagramSvg": "<svg viewBox=\"0 0 640 190\" class=\"w-full h-auto\">...</svg>",
    "imageSrc": null,
    "imageAlt": null,
    "points": [
      { "title": "Pedido (Request)", "body": "O app pede um dado específico (ex.: previsão do tempo)." },
      { "title": "Processamento", "body": "O servidor valida o pedido e busca as informações." },
      { "title": "Resposta (Response)", "body": "A API devolve só o resultado necessário, geralmente em JSON." }
    ],
    "examples": [
      {
        "label": "Exemplo real",
        "text": "Quando um app busca o clima atual, ele faz um pedido para uma API e recebe um JSON simples:",
        "code": "GET /clima?cidade=SP",
        "codeLang": "bash",
        "codeTitle": "request.http"
      }
    ],
    "pitfall": "Achar que API é sempre um site. Na verdade, é a ponte para programas conversarem entre si.",
    "quickCheck": {
      "question": "Na analogia do restaurante, quem representa a API?",
      "options": ["O cliente", "O garçom", "A cozinha"],
      "correct": 1,
      "explanation": "O garçom leva o pedido e traz a resposta — exatamente o papel da API entre dois sistemas."
    },
    "tldr": "API = contrato/ponte que permite um sistema pedir dados ou ações a outro sem expor como ele funciona por dentro."
  }
  ```
  Do not redesign the layout from scratch so every lesson keeps the exact same clean, easy-to-scan visual structure (including IDE-styled syntax-highlighted code blocks with copy button).
- **Markdown fallback**: if the user explicitly asks for plain text/Markdown or the environment does not support HTML artifacts, render the same sections cleanly in chat.

## Quality checks

- Always lead with the **real-world hook** before technical names.
- Short sentences, plain language, no unnecessary jargon (explain any technical term the first time it appears).
- Every lesson ends with **1 quick interactive check** and a 1-line offer to turn the topic into **`flashcards`** or a **`quiz`**.
