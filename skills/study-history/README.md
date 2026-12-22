# study-history

Mantém um **histórico local de estudos** para **qualquer matéria** (inglês, programação, certificações, provas, etc.) em `study-history.json`, com datas retroativas de revisão (**repetição espaçada**) e painel visual fixo.

**Funciona sozinha** (registrando manualmente no chat) ou integrada com `flashcards` e `quiz` através do mesmo arquivo JSON.

## Requisitos

Nenhum. Apenas um arquivo JSON local (por padrão em `~/.prado-skills/study-history.json`, ou `./study-history.json` se existir na pasta do projeto).

## Como a revisão espaçada funciona

| Resultado | Próximo intervalo |
|---|---|
| Novo / Revisar / Errou | `1 dia` |
| Acertei (progressão) | `1 → 3 → 7 → 14 → 30 → 60 dias` |

## Exemplos de uso

```txt
O que eu tenho para revisar hoje no meu histórico de estudos?
```

```txt
Mostre meu progresso e histórico de estudos (pode filtrar por matéria)
```

```txt
Registre no meu study-history que estudei Docker: acertei "docker ps -a" e preciso revisar "docker compose up -d"
```
