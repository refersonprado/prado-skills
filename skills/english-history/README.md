# english-history

Mantém um **histórico local de estudos de inglês** em `english-history.json`, com datas retroativas de revisão (**repetição espaçada**) para que você sempre saiba quais palavras e expressões estão vencidas ou atrasadas para revisar.

## Requisitos

Nenhum. Apenas um arquivo JSON local (por padrão em `~/.prado-skills/english-history.json`, ou `./english-history.json` se existir na pasta do projeto).

## Como a revisão espaçada funciona

| Resultado | Próximo intervalo |
|---|---|
| Novo / Revisar / Errou | `1 dia` |
| Acertei (progressão) | `1 → 3 → 7 → 14 → 30 → 60 dias` |

## Exemplos de uso

```txt
O que eu tenho para revisar hoje no meu histórico de inglês?
```

```txt
Mostre meu progresso e histórico de estudos de inglês
```

```txt
Registre no meu english-history que acertei "figure out" e "actually", e preciso revisar "run out of"
```
