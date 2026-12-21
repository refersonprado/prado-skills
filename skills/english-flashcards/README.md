# english-flashcards

Transforma qualquer tema, texto, letra de música ou lista de palavras em **flashcards de inglês** prontos para estudar — no chat (Markdown) ou em arquivo `.tsv` pronto para importar no **Anki**.

## Requisitos

Nenhum. Funciona apenas com Markdown (sem scripts ou dependências externas).

## O que vai em cada card

- **Frente:** palavra/expressão + classe gramatical (ex.: `phrasal verb`, `idiom`, `noun`)
- **Verso:** tradução natural em PT-BR, frase de exemplo no nível pedido, pronúncia em IPA e uma nota rápida quando fizer diferença (ex.: falso cognato, uso formal/informal ou sinônimos)

## Exemplos de uso

```txt
Crie 10 flashcards de inglês nível B1 sobre aeroporto e viagens
```

```txt
Gere flashcards com essas expressões: figure out, run out of, get along with, actually
```

```txt
Crie 15 flashcards nível B2 sobre reuniões de trabalho e exporte em arquivo TSV para importar no Anki
```

## Importando no Anki

Quando pedir o formato Anki (`.tsv`):

1. Abra o Anki → **Arquivo → Importar**
2. Selecione o arquivo `.tsv` gerado
3. Defina o separador como **Tabulação (Tab)**
4. Marque **Permitir HTML nos campos**
5. Mapeie as 3 colunas: `Frente`, `Verso`, `Etiquetas`
