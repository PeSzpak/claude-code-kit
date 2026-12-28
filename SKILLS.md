# Catálogo de skills

Todas as skills deste kit são públicas e servem para qualquer projeto. Cada linha diz o que a skill faz e quando ela entra. As que têm `/nome` só rodam quando você digita o comando; as outras o Claude carrega sozinho quando o assunto bate.

Instaladas em `~/.claude/skills/` pelo `instalar.sh`. A origem de cada uma está em `agents/.skill-lock.json`, e dá para atualizar com `npx skills update`.

## Processo de engenharia (addyosmani/agent-skills)

| Skill | O que faz |
|---|---|
| `spec-driven-development` | Escreve a especificação (PRD, requisitos) antes de codar um projeto ou feature nova. |
| `planning-and-task-breakdown` | Quebra uma especificação em tarefas pequenas, ordenadas e implementáveis. |
| `incremental-implementation` | Entrega a mudança em fatias finas, cada uma verificada antes da próxima. |
| `test-driven-development` | Ciclo red-green-refactor: o teste que falha vem antes do código. |
| `debugging-and-error-recovery` | Depuração sistemática até a causa raiz quando teste, build ou comportamento quebra. |
| `code-review-and-quality` | Revisão em vários eixos (correção, legibilidade, segurança, desempenho) antes do merge. |
| `code-simplification` | Simplifica código que funciona mas está difícil de ler, sem mudar o comportamento. |
| `api-and-interface-design` | Desenho de APIs REST/GraphQL, contratos de tipo e fronteiras entre módulos. |
| `frontend-ui-engineering` | Interfaces de produção: acessíveis, responsivas e componentizadas. |
| `browser-testing-with-devtools` | Testa no navegador real pelo Chrome DevTools MCP: DOM, console, rede, desempenho. |
| `performance-optimization` | Mede e otimiza frontend, backend, queries e banco contra uma meta. |
| `security-and-hardening` | Endurece entrada de usuário, autenticação, armazenamento e integrações externas. |
| `observability-and-instrumentation` | Logs, métricas, tracing e alertas para o que roda em produção. |
| `ci-cd-and-automation` | Monta ou ajusta pipeline de build, testes e deploy. |
| `shipping-and-launch` | Checklist de lançamento para produção. |
| `git-workflow-and-versioning` | Commits, branches, conflitos e como separar trabalho bagunçado. |
| `deprecation-and-migration` | Remove sistemas antigos e migra usuários ou schema sem downtime. |
| `documentation-and-adrs` | Registra decisões de arquitetura (ADR) e documenta APIs e features. |
| `source-driven-development` | Confere cada decisão na documentação oficial antes de implementar. |
| `constraint-driven-development` | Grava a régua de qualidade em `CONSTRAINTS.md` e impede o agente de baixá-la (testes pulados, `@ts-ignore`). |
| `doubt-driven-development` | Revisão adversarial com contexto limpo antes de aceitar cada decisão importante. |
| `context-engineering` | Ajusta regras e contexto do agente quando a qualidade cai ou ao trocar de tarefa. |
| `idea-refine` | Transforma ideia vaga em conceito concreto, abrindo e depois afunilando opções. |
| `interview-me` | Entrevista de uma pergunta por vez até entender o que você quer de verdade. |
| `using-agent-skills` | Meta-skill: decide qual skill ou fluxo usa em cada tarefa. |

## Pensamento e conversa (mattpocock/skills)

| Skill | O que faz |
|---|---|
| `grilling` | Sabatina sem dó sobre um plano ou decisão para achar os buracos. |
| `handoff` | Resume a conversa num documento para outro agente continuar. |
| `improve-codebase-architecture` | Procura onde aprofundar a arquitetura, gera relatório HTML e discute a opção escolhida. |
| `tdd` | TDD com foco em testes de integração. |
| `teach` | Ensina um conceito novo dentro do seu próprio workspace. |

## Frontend e design

| Skill | O que faz |
|---|---|
| `frontend-design` (anthropics/skills) | Direção visual intencional: tipografia, estética, decisões que fogem do genérico. |
| `design-taste-frontend` (leonxlnx/taste-skill) | Direção de arte anti-"cara de IA" baseada em 247 sites premiados, com inspetor no navegador real. |
| `web-design-guidelines` (vercel-labs) | Audita UI contra as Web Interface Guidelines: acessibilidade, UX, boas práticas. |
| `vercel-composition-patterns` (vercel-labs) | Padrões de composição em React para fugir de excesso de props booleanas. |
| `vercel-react-best-practices` (vercel-labs) | Desempenho em React e Next.js segundo o time da Vercel. |
| `vercel-react-native-skills` (vercel-labs) | Boas práticas de React Native e Expo: listas, animações, desempenho. |
| `vercel-react-view-transitions` (vercel-labs) | Animações nativas com a View Transition API do React. |

## Visant (pedrojaques99/visant-skills-public)

| Skill | O que faz |
|---|---|
| `visant-killer` | Porta única de auditoria de UI: detectores, julgamento de frontend e motion, interrogatório final e nota. |
| `visant-frontend` | Cada escolha de interface amarrada à variável de negócio que ela move. |
| `visant-refine` | Anatomia comum para gráficos, medidores, sliders e painéis, para a tela parecer desenhada. |
| `visant-motion` | Tokens de easing e duração em CSS e framer-motion, com lint de motion. |
| `visant-copy` | Escreve e revisa copy em português no tom da Visant e pega tiques de IA. |
| `visant-methodology` | Metodologia de construção de marca em 9 etapas e 3 fases. |
| `visant-preflight` | Checagem antes de projeto grande de cliente: fontes, fotos, fonte da marca. |
| `visant-mcp-connect` | Conecta o MCP da Visant Labs (pede conta): guidelines, mockups, moodboard. |
| `visant-video-editor` | Edita vlogs, eventos e aulas a partir do bruto: cortes de silêncio, loudness, capítulos. |
| `visant-premiere-editor` | Monta o primeiro corte no Premiere Pro a partir de um plano de cortes em JSON. |
| `site-reels` | Grava as melhores cenas de um site (WebGL, 3D, scroll) em MP4 1080p para decks e showreels. |

## Vídeo e animação

| Skill | O que faz |
|---|---|
| `hyperframes` (heygen-com) | Cria e renderiza vídeo a partir de HTML: lançamentos, explicativos, gráficos, verticais. |
| `motionmaxxing` | Sistema de motion para web (clonado pelo instalador de Tejashmakwana/motionmaxxing). |

## Plataformas

| Skill | O que faz |
|---|---|
| `supabase` (supabase/agent-skills) | Qualquer tarefa com Supabase: banco, Auth, Edge Functions, Realtime, Storage. |
| `supabase-postgres-best-practices` (supabase/agent-skills) | Boas práticas de Postgres (schema, índices, RLS) para qualquer Postgres. |
| `deploy-to-vercel` (vercel-labs) | Faz deploy na Vercel e devolve o link. |
| `vercel-cli-with-tokens` (vercel-labs) | Vercel CLI com token em vez de login interativo (CI, scripts). |
| `vercel-optimize` (vercel-labs) | Otimiza custo e desempenho de projetos já publicados na Vercel a partir das métricas reais. |

## Navegador e automação

| Skill | O que faz |
|---|---|
| `agent-browser` (vercel-labs) | CLI de automação de navegador para agentes: navegar, preencher, clicar, capturar tela. |
| `playwright-cli` (microsoft) | Automação e testes com Playwright pela linha de comando. |

## Escrita e marketing

| Skill | O que faz |
|---|---|
| `copywriting` (coreyhaines31/marketingskills) | Copy de landing page, home, preços e produto, sem os tiques de texto de IA. |
| `ads` (coreyhaines31/marketingskills) | Estratégia de anúncios pagos (Google, Meta, LinkedIn): público, lance, otimização. |
| `writing-guidelines` (vercel-labs) | Revisa documentação e textos contra um guia de estilo. |
| `caveman` (JuliusBrussee/caveman) | Respostas secas e curtas, sem perder fato técnico. Liga com `/caveman`. |

## Utilitários

| Skill | O que faz |
|---|---|
| `graphify` | Transforma código, docs e imagens num grafo de conhecimento consultável (`/graphify`). Precisa do `graphify` (`uv tool install graphifyy`). |
| `find-skills` (vercel-labs/skills) | Procura e instala skills novas quando você pergunta "tem skill para X?". |
| `make-bot-ui` (pstack) | Monta uma página com botões que acorda um bot por webhook, sem expor a chave no navegador. |

## pstack (plugin `pstack@pstack-claude`)

Vêm pelo plugin com o prefixo `pstack:`. A cópia em `skills/` só é instalada com `--sem-plugins`.

| Skill | O que faz |
|---|---|
| `poteto-mode` | Estilo de trabalho completo: escolhe o playbook (bug, feature, refactor, PR) e verifica o resultado. |
| `poteto-help` | Ajuda a escolher skill, playbook ou princípio para a tarefa. |
| `setup-pstack` | Configura modelo e esforço por papel (gera o `pstack-models.md`). |
| `architect` | Esboça tipos, assinaturas e módulos antes do código, com vários modelos em paralelo. |
| `how` | Explica como um trecho funciona e onde uma mudança deve morar. |
| `why` | Investiga por que algo é assim: histórico, decisões, regressões, postmortems. |
| `interrogate` | Revisão adversarial com vários modelos para achar pontos cegos. |
| `arena` | Vários candidatos para a mesma tarefa; escolhe a base e enxerta o melhor dos outros. |
| `swarm` | Espalha N workers em paralelo (cobertura, corrida, exploração) e junta num relatório. |
| `figure-it-out` | Desenha um playbook sob medida para migração grande ou trabalho sem supervisão. |
| `blast-radius` | Acha o que a mudança pode quebrar fora do diff e prova o que a torna segura. |
| `correct` | Encontra erros que os agentes repetem no repo e torna cada um impossível (tipo, lint, teste). |
| `tdd` | TDD só quando pedido ou quando o teste é barato e óbvio. |
| `benchmark-checklist` | Valida uma medição de desempenho antes de reportar ou agir sobre ela. |
| `create-verification-skill` | Gera uma skill local que dirige o app como um usuário, para verificar mudanças. |
| `maintain-verification-skill` | Mantém essa skill de verificação fiel ao app. |
| `show-me-your-work` | Trilha de decisões em TSV para trabalho longo ou sem supervisão. |
| `reflect` | Três revisores leem a conversa e transformam aprendizados em edições de skills. |
| `automate-me` | Captura seu jeito de trabalhar numa skill própria. |
| `recall` | Reconstrói o seu contexto de trabalho recente a partir do histórico de chats ("onde parei?"). Não tem relação com nenhuma empresa. |
| `ketchup` | Resume o que mudou na conversa desde sua última mensagem e o que espera por você. |
| `bro` | Reescreve a última mensagem em linguagem simples, sem jargão. |
| `in-your-own-words` | Repete com outras palavras o que o agente entendeu do seu objetivo. |
| `teach` | Explica um trabalho inteiro de forma clara, juntando `how` e `why`. |
| `technical-writing` | Padrão de escrita técnica (Diátaxis, guia de estilo do Google) para docs, READMEs e PRs. |
| `unslop` | Corta marcas de texto de IA de qualquer escrita. |
| `no-comments` | Revisor que caça comentários desnecessários e gambiarras. |
| `typescript-best-practices` | Boas práticas de TypeScript em qualquer `.ts`/`.tsx`. |
| `principle-*` (24) | Princípios de engenharia que o `poteto-mode` cita: corrigir a causa raiz, provar que funciona, modelar o domínio, subtrair antes de somar, fronteiras de validação, idempotência, entre outros. |
