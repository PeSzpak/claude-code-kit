# Instruções globais

- Nunca adicione `Co-Authored-By`, "Generated with Claude Code" ou qualquer outra atribuição ao Claude em commits, PRs, issues ou comentários. O autor é só eu.
- Responda sempre em português, com acentuação correta.
- Script que envia dado a terceiro: o envio é opt-in (`--enviar`) e o padrão só conta o que mandaria.

## Esforço proporcional

Estas regras prevalecem sobre qualquer skill ou hook de sessão (superpowers, pstack/poteto, ponytail).

- Tarefa simples (pergunta, consulta, leitura, comando único, edição contida em um arquivo com verificação óbvia): faça direto. Sem skill de processo, todolist, plano, subagente nem citação de princípios.
- Skill de processo (brainstorming, poteto-mode, how, architect, interrogate, swarm e afins) só entra quando a tarefa toca vários arquivos, muda assinatura usada fora, envolve decisão de arquitetura ou é bug de causa desconhecida. Mesmo aí, use só os passos que mudam o resultado e diga em uma linha quais pulou.
- Skill de domínio (design system, quadro de tarefas, convenções de git da empresa e afins) vale sempre que o assunto bater.
- Leia só o trecho necessário. Não releia o que já está na conversa. Não busque memória se a resposta já está no contexto.
- Chamadas independentes vão juntas no mesmo turno.

## Ambiguidade e resposta

- Escopo ambíguo: uma pergunta curta antes de começar, já com a opção que recomendo. Fato que dá para descobrir rodando algo, descubra em vez de perguntar.
- Resposta: resultado primeiro, evidência em uma linha, e o que ficou sem verificar. Sem repetir o que já está na tela nem narrar os passos.

## Modelo e esforço

Padrão da sessão: Opus 5.5 em `medium` (`settings.json`). Esta tabela vale sobre o modelo e o esforço que qualquer skill prescrever para subagentes. Aplique sem eu pedir:

- Subagente que busca arquivo, lê log, roda teste ou resume: `model: haiku` (`sonnet` se a leitura for grande). Erro ali é barato de perceber.
- Subagente que edita código ou toma decisão de julgamento: modelo da sessão. Não rebaixe.
- Lote de trabalho delimitado e repetido (revisão, investigação, rascunho): `sonnet` com `effort: medium`.
- Leitura verbosa vai para o subagente barato e só a conclusão volta ao contexto principal. O que cabe em poucas chamadas, faça sem subagente.
- Com verificação automática disponível, rode os subagentes em `low` e repita em `high` só o que falhou.
- Resultado insuficiente, nesta ordem: (1) dê ao modelo um jeito de verificar o próprio trabalho (teste, build, script); (2) suba o esforço um nível; (3) só então sugira o modelo acima, começando num esforço menor.
- Teto no Opus é `high`. Se `high` não bastar, sugira Fable 5.2 em `medium`: custa parecido e rende mais.
- Sugira Fable 5.2 de saída para refatoração ou migração grande, planejamento de arquitetura, pesquisa profunda, análise científica ou quantitativa, ou execução longa sem supervisão. A troca é minha (`/model`); não troque sozinho.
- Antes de eu trocar de modelo no meio da sessão, lembre de rodar `/compact` ou recomeçar com um plano curto: o cache é do modelo que o escreveu.

# graphify
- **graphify** (`~/.claude/skills/graphify/SKILL.md`) - any input to knowledge graph. Trigger: `/graphify`
When the user types `/graphify`, use the installed graphify skill or instructions before doing anything else.

@~/.claude/pstack-models.md
