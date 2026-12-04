# Claude Code – ALL INCLUDE (uso pessoal)

Minha configuração do Claude Code, pronta para outra máquina ou conta.

## Instalar

```bash
git clone https://github.com/PeSzpak/claude-code-kit.git && cd claude-code-kit
./instalar.sh                 # tudo
./instalar.sh --sem-plugins   # não roda `claude plugin install`
./instalar.sh --sem-semaforo  # pula o semáforo do Windows
```

Precisa de `jq` (e do `claude` no PATH para instalar os plugins). Pode rodar mais de uma vez.
Tudo o que for sobrescrito vai para `~/.claude/backup-all-include-<data>/`. Um `settings.json` existente é **mesclado**: o kit vence nas chaves dele, o resto (permissões etc.) fica.

## O que entra

| Item | Onde vai parar |
|---|---|
| **Co-autoria bloqueada** – `attribution` vazio + `includeCoAuthoredBy: false` | `~/.claude/settings.json` |
| **Hook anti co-autoria** – barra `git commit` / `gh pr` com Co-Authored-By de IA, "Generated with", 🤖 (lê também `-F` / `--body-file`) | `~/.claude/hooks/bloquear-coautoria.sh` |
| Regras globais: sem atribuição, português, esforço proporcional (skill de processo só em tarefa grande), resposta curta, tabela de modelo e esforço por tipo de subagente | `~/.claude/CLAUDE.md` |
| Modelo `opus`, idioma português, tema escuro, TUI fullscreen, workflows ligados, autoMode com soft-deny para `prod` | `settings.json` |
| Movimento reduzido, sem dicas no spinner | `settings.local.json` |
| **Semáforo** flutuante no Windows (pensando/esperando/pronto/erro) via hooks | `~/.claude/semaforo/` + `C:\Users\<você>\.claude-semaforo\` |
| **53 skills do pstack** (architect, arena, swarm, tdd, why, how, reflect, principle-*…) + `pstack-models.md` (modelo e esforço por papel: sonnet/haiku para leitura, opus @high para julgamento, fable @medium no topo) | `~/.claude/skills/`, `~/.agents/` |
| **Plugins**: superpowers, skill-creator, frontend-design, code-review, github, code-simplifier, claude-md-management, claude-code-setup, sentry, claude-discord-presence | `enabledPlugins` + instalação |

O semáforo só funciona no WSL; fora dele o instalador remove esses hooks sozinho. Clique direito fecha a janela, arrastar move.

## O que ficou de fora (de propósito)

- **Artifacts** e as skills sincronizadas do claude.ai (docs, pdf, pptx…) – vêm com a conta, não precisam de cópia.
- **Tokens e credenciais** – nenhum foi copiado (login, MCPs). Depois de instalar: `claude` → `/login`; GitHub: `/plugin` → configurar o token do plugin github; Sentry autentica no primeiro uso.
- **Memória** – nada de memória vai no repo: nem claude-mem, nem memórias por projeto.

## Verificar

No Claude Code: `/hooks` (deve listar `bloquear-coautoria.sh`), `/plugin`, `/skills`, `/config`.
