# `study-history.json` Schema

Default location: `~/.prado-skills/study-history.json` (or `./study-history.json` if present in the current workspace).

```json
{
  "version": 1,
  "updated_at": "2026-12-22",
  "items": [
    {
      "item": "figure out",
      "subject": "english",
      "detail": "entender, descobrir, resolver",
      "example": "I finally figured out why my laptop was so slow.",
      "level": "B1",
      "tags": ["daily"],
      "seen": 2,
      "correct": 2,
      "review": 0,
      "interval_days": 3,
      "last_reviewed": "2026-12-22",
      "next_review": "2026-12-25"
    },
    {
      "item": "docker ps -a",
      "subject": "docker",
      "detail": "lista todos os containers, incluindo os parados",
      "example": "docker ps -a",
      "level": "Iniciante",
      "tags": ["cli"],
      "seen": 1,
      "correct": 0,
      "review": 1,
      "interval_days": 1,
      "last_reviewed": "2026-12-22",
      "next_review": "2026-12-23"
    }
  ],
  "sessions": [
    {
      "date": "2026-12-22",
      "skill": "flashcards",
      "subject": "english",
      "topic": "Dia a dia",
      "level": "B1",
      "score": 2,
      "total": 3
    }
  ]
}
```
