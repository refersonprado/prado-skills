# prado-skills

<p align="center">
  <a href="README.md"><strong>English</strong></a> ·
  <a href="LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/license-MIT-8A6A3F?style=flat-square&labelColor=1B2632"></a>
  <img alt="Skills" src="https://img.shields.io/badge/skills-3-2F8A5B?style=flat-square&labelColor=1B2632">
</p>

**Skills atômicas para agentes de IA focadas no dia a dia, aprendizado e produtividade.**
Cada skill faz um único trabalho bem feito — você instala só o que precisa, reaproveita em qualquer projeto e adapta do seu jeito.

## Skills

| Skill | Trabalho | Exemplo de uso |
|---|---|---|
| **Inglês e Idiomas** | | |
| [`english-flashcards`](skills/english-flashcards) | Transforma temas, textos ou listas de palavras em flashcards de inglês (HTML interativo ou `.tsv` para o Anki). | `Crie 10 flashcards de inglês nível B1 sobre viagens` |
| [`english-quiz`](skills/english-quiz) | Roda um quiz interativo de inglês (HTML visual ou uma pergunta por vez) com feedback, placar e revisão de erros. | `Faça um quiz de inglês nível B1 sobre viagens` |
| [`english-history`](skills/english-history) | Mantém histórico local (`english-history.json`) com datas retroativas de revisão (repetição espaçada) e painel de progresso. | `O que eu tenho para revisar hoje no meu histórico de inglês?` |

A pasta de cada skill tem seu próprio `README.md` com exemplos, formato e instruções.

## Como instalar

### Pelo terminal

```sh
git clone https://github.com/refersonprado/prado-skills.git && cd prado-skills
scripts/install.sh                      # instala todas as skills
scripts/install.sh english-flashcards   # ou apenas as que você quiser
```

Por padrão, as skills são copiadas para `~/.claude/skills` (ou o diretório definido em `SKILLS_DIR`).

Exemplos para outros agentes:

```sh
SKILLS_DIR=~/.agents/skills scripts/install.sh
SKILLS_DIR=.agent/skills scripts/install.sh
```

### Pedindo para o seu agente de IA

```txt
Clone https://github.com/refersonprado/prado-skills and install the skills for me, following its AGENTS.md.
```

## Estrutura

```text
prado-skills/
├── skills/
│   └── <nome>/
│       ├── SKILL.md     # Instruções para o agente
│       └── README.md    # Uso e exemplos para humanos
├── scripts/
│   └── install.sh       # Instalador (todas ou seletivo)
├── AGENTS.md            # Guia de instalação e manutenção para agentes
├── CONTRIBUTING.md      # Como criar uma nova skill
├── README.md            # Documentação em inglês
└── README.pt-BR.md      # Documentação em português
```

## Licença

[MIT](LICENSE)
