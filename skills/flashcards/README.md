# flashcards

Transforma qualquer tema, texto, artigo, código, letra de música ou lista de conceitos em **flashcards visuais e interativos** — com template HTML fixo (flip 3D, barra fina de progresso, fila de revisão, resumo final, botão **Copiar p/ histórico** e exportação `.tsv` para o Anki).

Funciona para **qualquer conteúdo**: idiomas (com áudio e IPA automáticos), programação, certificações, concursos, história, matemática etc.

## Requisitos

Nenhum. Funciona apenas com Markdown (e gera HTML autocontido quando o agente suporta artefatos visuais).

## Exemplos de uso

```txt
Crie 10 flashcards de inglês nível B1 sobre aeroporto e viagens
```

```txt
Gere 8 flashcards sobre comandos essenciais do Docker (nível iniciante)
```

```txt
Crie flashcards com essas expressões: figure out, run out of, actually
```

```txt
Crie 15 flashcards sobre SQL JOINs e exporte em TSV para importar no Anki
```

## Importando no Anki

Quando baixar ou pedir o formato Anki (`.tsv`):

1. Abra o Anki → **Arquivo → Importar**
2. Selecione o arquivo `.tsv` gerado
3. Defina o separador como **Tabulação (Tab)**
4. Marque **Permitir HTML nos campos**
5. Mapeie as 3 colunas: `Frente`, `Verso`, `Etiquetas`
