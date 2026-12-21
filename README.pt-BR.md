# prado-skills

<p align="center">
  <a href="README.md"><strong>English</strong></a> ·
  <a href="LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/license-MIT-8A6A3F?style=flat-square&labelColor=1B2632"></a>
  <img alt="Status beta" src="https://img.shields.io/badge/status-beta-B87A12?style=flat-square&labelColor=1B2632">
</p>

**Skills atômicas para agentes de IA focadas no dia a dia, aprendizado e produtividade.**
Cada skill faz um único trabalho bem feito — você instala só o que precisa, reaproveita em qualquer projeto e adapta do seu jeito.

## Skills

| Skill | Trabalho | Exemplo de uso |
|---|---|---|
| _Em breve_ | As primeiras skills serão adicionadas em `skills/beta/` | — |

> Novas skills começam em `skills/beta/` enquanto são testadas e refinadas no uso real.

## Como instalar

### Pelo terminal

```sh
git clone https://github.com/refersonprado/prado-skills.git && cd prado-skills
scripts/install.sh                 # instala todas as skills
scripts/install.sh <nome-da-skill> # ou apenas as que você quiser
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
│   └── beta/
│       └── <nome>/
│           ├── SKILL.md     # Instruções para o agente
│           └── README.md    # Uso e exemplos para humanos
├── scripts/
│   └── install.sh           # Instalador (todas ou seletivo)
├── AGENTS.md                # Guia de instalação e manutenção para agentes
├── CONTRIBUTING.md          # Como criar uma nova skill
├── README.md                # Documentação em inglês
└── README.pt-BR.md          # Documentação em português
```

## Licença

[MIT](LICENSE)
