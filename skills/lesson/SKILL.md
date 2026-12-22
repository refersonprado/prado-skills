---
name: lesson
description: Explain any topic or concept (tech, languages, science, history, finance, etc.) in an easy, beginner-friendly visual HTML article using a fixed editorial template with a whiteboard SVG flowchart, tinted eyebrow narrative sections (scenario, what breaks, concept, example), inline code pills, IDE syntax-highlighted code blocks, and a quick interactive comprehension check. Use when the user asks to learn, understand, or get a simple visual lesson/explanation about any subject.
---

# Lesson

Turn any topic or concept into a **clean, editorial visual lesson** — starting from a concrete scenario and what breaks before naming the technical concept.

## Input handling

Infer from the user's request (do not ask unnecessary questions unless the topic is empty):

- **Topic**: anything the user wants to understand (e.g. "o que é uma API", "Docker vs VM", "Present Perfect", "juros compostos").
- **Level**: default to simple/beginner-friendly; adjust if the user asks for intermediate or deeper detail.
- **Language**: respond in the user's language (default PT-BR), keeping standard technical terms/English examples when helpful.

## Diagram style rules (whiteboard pastel SVG)

- Place the main overview flowchart in `diagramSvg` (and optional inline diagrams inside individual `sections`).
- Use a crisp **whiteboard aesthetic**:
  - Soft tinted rounded rectangles (`rx="6"` or `rx="8"`) with thin `1.3px` matching borders:
    - Neutral input/context: fill `#f3f4f6` (or `rgba(148,163,184,0.14)`), stroke `#cbd5e1`
    - Core concept: fill `rgba(91,76,226,0.10)`, stroke `#5b4ce2`
    - Good / success path: fill `rgba(22,163,74,0.11)`, stroke `#16a34a`
    - Problem / regression / error: fill `rgba(220,38,38,0.09)`, stroke `#dc2626`
    - Loopback / retry arrows: `#b45309`
  - Orthogonal right-angle connectors (`M x y L x y`) with small sharp arrowheads (`<marker>`) and short crisp labels (`11px`–`12px`).
  - Keep box labels short (2–4 words + optional monospace detail line).

## Output mode

- **Interactive HTML artifact (default when the environment supports HTML/Generative UI artifacts)**: **always** start from [templates/lesson.html](templates/lesson.html) and replace only `__LESSON_JSON__` with:
  ```json
  {
    "title": "O que é uma API?",
    "subtitle": "No fim você consegue explicar por que apps não acessam o banco de dados direto — e quem faz essa ponte.",
    "diagramSvg": "<svg viewBox=\"0 0 640 170\" class=\"w-full h-auto\">...</svg>",
    "imageSrc": null,
    "imageAlt": null,
    "sections": [
      {
        "eyebrow": "O cenário",
        "tone": "blue",
        "title": "Um app que mostra a previsão do tempo",
        "paragraphs": [
          "Use crases para chips inline como `Request` e `Response`, e **negrito** para ênfase leve."
        ],
        "diagramSvg": "<svg ...>...</svg>",
        "after": "Texto curto fechando o diagrama."
      },
      {
        "eyebrow": "O que quebra",
        "tone": "red",
        "title": "Por que não acessar o banco direto?",
        "paragraphs": ["..."]
      },
      {
        "eyebrow": "Na prática",
        "tone": "green",
        "title": "Um pedido real em código",
        "paragraphs": ["..."],
        "code": "const res = await fetch(\"https://api.exemplo.com/clima?cidade=SP\");\nconst dados = await res.json();",
        "codeLang": "js",
        "codeTitle": "clima.js"
      }
    ],
    "quickCheck": {
      "question": "Pergunta rápida para confirmar o entendimento?",
      "options": ["Opção A", "Opção B", "Opção C"],
      "correct": 1,
      "explanation": "Explicação curta em 1 frase."
    },
    "tldr": "Resumo direto em 1 frase."
  }
  ```
  Supported `tone` values for sections: `blue`, `red`, `indigo`, `green`, `amber`.
  Do not redesign the layout from scratch so every lesson keeps this exact editorial look (whiteboard SVG flowcharts, tinted eyebrow badges, inline code pills, and GitHub Dark IDE code blocks with line numbers).
- **Markdown fallback**: if the user explicitly asks for plain text/Markdown or the environment does not support HTML artifacts, render the same sections cleanly in chat.

## Quality checks

- Always tell a short, concrete story: **O cenário** → **O que quebra** → **A solução / conceito** → **Na prática**.
- Keep paragraphs short (2–4 lines max).
- End with **1 quick interactive check** and a 1-line offer to turn the topic into **`flashcards`** or a **`quiz`**.
