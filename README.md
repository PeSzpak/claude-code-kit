# Claude Code – ALL INCLUDE (uso pessoal)

Minha configuração do Claude Code, pronta para outra máquina ou conta.

## Instalar

```bash
git clone https://github.com/PeSzpak/claude-code-kit.git && cd claude-code-kit
./instalar.sh                 # tudo
./instalar.sh --sem-plugins   # não roda `claude plugin install`
./instalar.sh --sem-semaforo  # não liga o plugin semaforo
./instalar.sh --semaforo-wsl  # hooks antigos do semáforo (só WSL)
```

Precisa de `jq` (e do `claude` no PATH para instalar os plugins). Pode rodar mais de uma vez.
Tudo o que for sobrescrito vai para `~/.claude/backup-all-include-<data>/`. Um `settings.json` existente é **mesclado**: o kit vence nas chaves dele, o resto (permissões etc.) fica.

## O que entra

| Item | Onde vai parar |
|---|---|
| **Co-autoria bloqueada** – `attribution` vazio + `includeCoAuthoredBy: false` | `~/.claude/settings.json` |
| **Hook anti co-autoria** – barra `git commit` / `gh pr` com Co-Authored-By de IA, "Generated with", 🤖 (lê também `-F` / `--body-file`) | `~/.claude/hooks/bloquear-coautoria.sh` |
| Regras globais: sem atribuição, português, esforço proporcional (skill de processo só em tarefa grande), resposta curta, tabela de modelo e esforço por tipo de subagente | `~/.claude/CLAUDE.md` |
| Modelo `opus` (Opus 5.6) com esforço `high`, idioma português, tema escuro, TUI fullscreen, workflows ligados, autoMode com soft-deny para `prod` | `settings.json` |
| Movimento reduzido, sem dicas no spinner | `settings.local.json` |
| **Semáforo** flutuante (pensando/esperando/pronto/erro) pelo plugin `semaforo@semaforo` (Mac, Linux, WSL). Os hooks antigos só do WSL ficam em `--semaforo-wsl` | plugin |
| **rtk** – hook que enxuga a saída do Bash + `RTK.md` importado no CLAUDE.md (só se o `rtk` estiver instalado) | `settings.json`, `~/.claude/RTK.md` |
| **Status line** com modelo e barra de contexto (verde/amarelo/vermelho + COMPACTA) e **temas** `bruce-wayne` (padrão) e `theminha-dos-guri` | `~/.claude/statusline-command.sh`, `~/.claude/themes/` |
| **62 skills avulsas**, descritas uma a uma em [SKILLS.md](SKILLS.md) (`skills-extras/`: addyosmani, mattpocock, vercel, supabase, visant, taste, caveman, hyperframes, graphify…) + **motionmaxxing** (clonado) + graphify via `uv tool install graphifyy` | `~/.claude/skills/` |
| **53 skills do pstack** (só com `--sem-plugins`; com plugins elas vêm do `pstack@pstack-claude`) (architect, arena, swarm, tdd, why, how, reflect, principle-*…) + `pstack-models.md` (modelo e esforço por papel: sonnet/haiku para leitura, opus @high para julgamento, fable @high no topo) | `~/.claude/skills/`, `~/.agents/` |
| **MCP** `asaas` (documentação pública da API do Asaas, sem chave) | `claude mcp` escopo usuário |
| **Hooks do Roblox Studio** (não fazem nada se o Roblox Studio não estiver instalado) | `settings.json` |
| **Plugins** (30): pstack, superpowers, ponytail, semaforo, brag, warp, vercel, cloudflare, railway, playwright, swift-lsp, security-guidance, artist-portfolio, easier-life-skills (find-skills, brainstorm, docs, code-audit, security-review, site-audit, dependency-audit), skill-creator, frontend-design, code-review, github, code-simplifier, claude-md-management, claude-code-setup, sentry, claude-discord-presence. Os marketplaces saem de `extraKnownMarketplaces` | `enabledPlugins` + instalação |

O semáforo só funciona no WSL; fora dele o instalador remove esses hooks sozinho. Clique direito fecha a janela, arrastar move.

## O que ficou de fora (de propósito)

- **Artifacts** e as skills sincronizadas do claude.ai (docs, pdf, pptx…) – vêm com a conta, não precisam de cópia.
- **Tokens e credenciais** – nenhum foi copiado (login, MCPs). Depois de instalar: `claude` → `/login`; GitHub: `/plugin` → configurar o token do plugin github; Sentry autentica no primeiro uso.
- **Memória** – nada de memória vai no repo: nem claude-mem, nem memórias por projeto.

## Verificar

No Claude Code: `/hooks` (deve listar `bloquear-coautoria.sh`), `/plugin`, `/skills`, `/config`.
