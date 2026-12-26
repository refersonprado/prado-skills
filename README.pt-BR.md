<p align="center"><img src="docs/assets/banner.jpg" alt="prado-skills: atomic AI agent skills for learning & everyday life" width="100%"></p>

<p align="center">
  <a href="README.md"><strong>English</strong></a> ·
  <a href="LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/license-MIT-8A6A3F?style=flat-square&labelColor=1B2632"></a>
  <img alt="Skills" src="https://img.shields.io/badge/skills-15-2F8A5B?style=flat-square&labelColor=1B2632">
  <a href="CHANGELOG.md"><img alt="Release" src="https://img.shields.io/badge/release-v0.1.0-5B4CE2?style=flat-square&labelColor=1B2632"></a>
</p>

**Skills atômicas para agentes de IA focadas em aprendizado, dia a dia e produtividade.**
Cada skill faz um único trabalho bem feito — você instala só o que precisa, reaproveita em qualquer projeto e adapta do seu jeito.

<p align="center"><img src="docs/assets/hld.svg" alt="Como as 5 skills do prado-skills se conectam" width="760"></p>

## Skills

| Skill | Trabalho | Exemplo de uso |
|---|---|---|
| **Estudo e Aprendizado** | | |
| [`lesson`](skills/lesson) | Explica **qualquer assunto** de forma simples e visual (template HTML fixo com diagrama/imagem, analogia, exemplos e teste rápido). | `Me explique o que é uma API de forma bem simples` |
| [`flashcards`](skills/flashcards) | Gera flashcards visuais e interativos para **qualquer assunto** (template HTML fixo, áudio opcional para idiomas e `.tsv` para o Anki). | `Crie 10 flashcards de inglês nível B1 sobre viagens` |
| [`quiz`](skills/quiz) | Roda um quiz visual e interativo para **qualquer assunto** (template HTML fixo, feedback imediato, placar e refazer erros). | `Faça um quiz sobre Docker nível iniciante` |
| [`study-history`](skills/study-history) | Mantém histórico local (`study-history.json`) com datas retroativas de revisão (repetição espaçada) e painel visual com filtro por matéria. | `O que eu tenho para revisar hoje no meu histórico?` |
| **Idiomas** | | |
| [`conversation-practice`](skills/conversation-practice) | Simula conversas reais em outro idioma com correções leves, sugestões naturais e resumo final para estudo. | `Quero praticar conversação em inglês B1 em uma cafeteria` |
| **Engenharia de Software** | | |
| [`grill-me`](skills/grill-me) | Ponto de entrada manual (`disable-model-invocation: true`) que aciona `grilling` para estressar um plano ou design. | `/grill-me Teste meu plano de cache` |
| [`grilling`](skills/grilling) | Entrevista implacável por árvore de decisões em rodadas pela *frontier* (`❓` / `➡️`), separando fatos de decisões. | `Me sabatine nessa arquitetura antes de codar` |
| [`spec-planner`](skills/spec-planner) | Sintetiza a conversa e o código em uma spec com *testing seams*, allow-list e critérios de aceite. | `Sintetize nossa conversa em uma spec` |
| [`worktree-orchestrator`](skills/worktree-orchestrator) | Divide uma spec em subtarefas paralelas sem conflito, gerando comandos `git worktree` e prompts para executores. | `Divida docs/tasks/004-billing.md em worktrees` |
| [`code-reviewer`](skills/code-reviewer) | Faz revisão independente e read-only de um `git diff` checando critérios de aceite, segurança, bugs e testes. | `Revise as alterações desta branch contra main` |
| [`session-handoff`](skills/session-handoff) | Atualiza um `STATE.md` curto (máx. 60 linhas) com foco atual, decisões e próximos passos para retomar sem perder contexto. | `Atualize o STATE.md antes de eu trocar de projeto` |
| [`docs-adr`](skills/docs-adr) | Cria Architecture Decision Records (ADRs) sequenciais e atualiza `docs/architecture.md` em decisões estruturais. | `Crie um ADR sobre a escolha do PostgreSQL` |
| [`pr-writer`](skills/pr-writer) | Gera mensagens de Conventional Commit em inglês e descrições estruturadas de PR/MR baseadas no diff real. | `Escreva a descrição de PR desta branch` |
| [`create-skill`](skills/create-skill) | Meta-skill que transforma fluxos repetitivos em uma nova skill atômica e portável (`SKILL.md` + `README.md`). | `Transforme meu checklist de migration em uma skill` |
| [`create-agent`](skills/create-agent) | Meta-skill que cria perfis de subagentes com menor privilégio, tier de modelo, escopo, checklist e guardrails. | `Crie um agente read-only de auditoria de segurança` |

> Todas as skills funcionam de forma independente (`study-history` pode ser usada sozinha!), mas se combinam pelo arquivo `study-history.json`.

A pasta de cada skill tem seu próprio `README.md` com exemplos, formato e instruções.

## Como instalar

### Linux / macOS / WSL (Bash)

```sh
git clone https://github.com/refersonprado/prado-skills.git && cd prado-skills
scripts/install.sh              # instala todas as skills
scripts/install.sh flashcards   # ou apenas as que você quiser
```

### Windows (PowerShell)

```powershell
git clone https://github.com/refersonprado/prado-skills.git; cd prado-skills
.\scripts\install.ps1              # instala todas as skills
.\scripts\install.ps1 flashcards   # ou apenas as que você quiser
```

Por padrão, as skills são copiadas para `~/.claude/skills` (ou o diretório definido em `SKILLS_DIR` / `-SkillsDir`).

Exemplos para outros agentes:

```sh
SKILLS_DIR=~/.agents/skills scripts/install.sh
```

```powershell
.\scripts\install.ps1 -SkillsDir "$HOME\.agents\skills"
.\scripts\install.ps1 -SkillsDir .agent\skills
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
│       ├── README.md    # Uso e exemplos para humanos
│       └── templates/   # Layouts HTML fixos (quando aplicável)
├── scripts/
│   ├── install.sh       # Instalador (Linux / macOS / WSL)
│   └── install.ps1      # Instalador (Windows PowerShell)
├── AGENTS.md            # Guia de instalação e manutenção para agentes
├── CONTRIBUTING.md      # Como criar uma nova skill
├── README.md            # Documentação em inglês
└── README.pt-BR.md      # Documentação em português
```

## Licença

[MIT](LICENSE)
