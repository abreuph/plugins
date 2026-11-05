# CodeRune

**CodeRune** é uma skill global para **operações modulares no modo Craft, Code Review, Refactoring seguro e desenvolvimento orientado por especificações no modo Forge**.

Ela pode ser usada em projetos frontend, backend, infraestrutura, bibliotecas, APIs ou repositórios mistos, sem ficar presa a uma linguagem ou framework específico.

## O que ela faz

Antes de iniciar a revisão, a CodeRune identifica automaticamente:

- linguagens;
- frameworks;
- bibliotecas;
- arquitetura;
- ferramentas de build;
- linters;
- formatters;
- type checkers;
- testes;
- banco de dados;
- CI/CD;
- convenções e instruções do próprio projeto.

Depois dessa descoberta, aplica somente os padrões e boas práticas relevantes para aquela stack.

## O que é analisado

A CodeRune verifica, entre outros pontos:

- corretude do código;
- segurança;
- regras de negócio;
- integridade de dados;
- concorrência e idempotência;
- contratos e compatibilidade;
- arquitetura;
- performance;
- testes;
- Clean Code;
- naming;
- legibilidade;
- manutenibilidade;
- dívida técnica.

## Filosofia

A skill segue uma abordagem pragmática:

```text
correto > elegante
seguro > conveniente
simples > complexo
legível > inteligente
consistente > preferência pessoal
pequena mudança > grande reescrita
```

Ela utiliza uma base de referências conceituais aberta. Entre as principais estão:

- *Implementing Effective Code Reviews* — Alexandru Bolboaca
- *Clean Code* — Robert C. Martin
- *The Pragmatic Programmer* — Andrew Hunt e David Thomas
- *Code Complete* — Steve McConnell
- *Refactoring* — Martin Fowler
- *Working Effectively with Legacy Code* — Michael Feathers
- *A Philosophy of Software Design* — John Ousterhout
- OWASP, quando aplicável à segurança

A CodeRune **não fica limitada a essas referências**. Ela também pode utilizar documentação oficial das tecnologias detectadas, standards, RFCs, especificações, orientações de segurança, decisões arquiteturais do projeto, OpenSpec e outras fontes técnicas confiáveis e relevantes.

As referências não são tratadas como regras absolutas: o contexto do projeto, seus requisitos e os padrões oficiais da tecnologia têm prioridade.

## Modos de uso

A CodeRune pode ser usada para:

- `craft prd`, `bug`, `refactor-plan`, `techspec`, `tasks`, `execute` e `review` como aliases opcionais das skills Feature Flow originais;
- revisão sem alterações;
- revisão de diff, branch, Pull Request ou Merge Request;
- revisão de arquivo;
- revisão de módulo;
- revisão completa do repositório;
- revisão com correções seguras;
- refatoração;
- planejamento de refatoração;
- revisão de arquitetura;
- revisão de segurança;
- revisão de performance;
- revisão de testes;
- direção e revisão de UI/UX, responsividade e acessibilidade;
- `forge explore` para investigar uma ideia sem implementar;
- `forge propose` para criar proposta, specs, design e tarefas;
- `forge update` para revisar o planejamento;
- `forge apply` para implementar as tarefas;
- `forge review` para revisão independente contra spec e evidências;
- `forge sync` para atualizar as specs principais sem arquivar;
- `forge archive` para encerrar uma mudança aprovada e sincronizada;
- `forge fix`, `secure`, `migrate`, `data`, `optimize`, `design`, `specify` e `clarify` como atalhos especializados;

## Subagentes CodeRune

A CodeRune agora organiza análises e mudanças por um pequeno time de especialistas. **Ryze** é o orquestrador e chama somente os guerreiros necessários para cada tarefa:

| Guerreiro | Responsabilidade |
| --- | --- |
| **Ryze** | orquestração, escopo e síntese final |
| **Vel'Koz** | análise profunda, rastreamento e causa raiz |
| **Lux** | clareza, naming, documentação, DX e ergonomia |
| **Hwei** | UI/UX, direção visual, interação, responsividade e acessibilidade |
| **Sona** | produto, regras de negócio, escopo e critérios de aceitação |
| **Azir** | arquitetura, design técnico, contratos e ADRs |
| **Sett** | regras do projeto, governança e precedência |
| **Zilean** | memória factual, contexto durável e glossário |
| **Swain** | dados, banco, integridade, queries e migrations |
| **Dr. Mundo** | performance mensurável, profiling e regressões |
| **Malphite** | build, infraestrutura, dependências, migrations e estabilidade |
| **Braum** | segurança, auth, permissões, secrets e trust boundaries |
| **Ornn** | implementação, refatoração e `forge apply` |
| **Sion** | testes, regressão, edge cases e resiliência |
| **Viktor** | revisão independente e veredito de prontidão |

A CodeRune **não chama todos por padrão**. No Craft, Ryze delega à skill original e preserva integralmente seu contrato. No Forge, o OpenSpec é a fonte de verdade e Ryze funciona como roteador de contexto. O fluxo padrão de implementação é **Ryze → Ornn → Sion**; especialistas entram somente quando existe um motivo técnico claro. Viktor permanece independente da implementação. `--with <slug>` aceita `velkoz`, `lux`, `hwei`, `sona`, `azir`, `sett`, `zilean`, `swain`, `dr-mundo`, `malphite` ou `braum`; isso não remove agentes obrigatórios nem amplia a fase.

Exemplos:

```text
craft prd           → Ryze → create-prd (Sona)
craft bug           → Ryze → create-bug-report (Vel'Koz)
craft refactor-plan → Ryze → create-refactor-plan
craft techspec      → Ryze → create-techspec (Azir)
craft tasks         → Ryze → create-tasks
craft execute       → Ryze → execute-task
craft review        → Ryze → review-feature
forge explore       → Ryze → Vel'Koz
forge propose       → Ryze (+ especialista quando necessário)
forge update        → Ryze (+ especialista diretamente relacionado)
forge apply comum   → Ryze → Ornn → Sion
forge apply UI      → Ryze → Hwei (preflight) → Ornn → Hwei (render) → Sion
forge review        → Ryze → Sion → Viktor
forge sync          → Ryze
forge archive       → Ryze (após review + sync)
forge fix           → Ryze → Vel'Koz → Ornn → Sion
forge secure        → Ryze → Braum → Ornn → Sion
forge migrate       → Ryze → Malphite → Ornn → Sion
forge data          → Ryze → Swain → Ornn → Sion
forge optimize      → Ryze → Dr. Mundo → Ornn → Sion
forge design        → Ryze → Hwei → Ornn → Hwei → Sion
forge specify       → Ryze → Sona
forge clarify       → Ryze → Lux
```

Os contratos detalhados estão em `agents/`.

## Craft

Craft fornece uma interface CodeRune opcional para as skills modulares já instaladas:

```text
$coderune craft prd <feature>
$coderune craft bug <bug>
$coderune craft refactor-plan <refatoração>
$coderune craft techspec <feature ou pasta>
$coderune craft tasks <pasta do item>
$coderune craft execute <pasta opcional> <N|all> [modo]
$coderune craft review <pasta do item>
```

Cada comando delega para `create-prd`, `create-bug-report`, `create-refactor-plan`, `create-techspec`, `create-tasks`, `execute-task` ou `review-feature`. As skills diretas continuam funcionando e permanecem como autoridade do procedimento. Craft não copia sua lógica, não pula perguntas ou aprovações, não muda formatos e não converte automaticamente `docs/` para `openspec/`. Se a skill de destino não estiver instalada, a operação para e informa a dependência ausente.

## Forge e OpenSpec

A CodeRune inclui dentro da própria pasta o ciclo `explore → propose → update → apply → review → sync → archive`.

Não é necessário instalar plugin, skills `openspec-*`, CLI OpenSpec, Node.js ou qualquer dependência adicional. Se o CLI já existir no projeto, ele pode ser usado apenas como validação opcional.

Para compartilhar, copie a pasta completa `coderune` para o diretório de skills do outro usuário. No Windows, normalmente:

```text
C:\Users\<usuario>\.codex\skills\coderune
```

Depois disso, a skill pode ser chamada, por exemplo, com:

```text
$coderune forge propose criar autenticação com JWT
$coderune craft prd criar autenticação com JWT
$coderune forge propose otimizar busca --with dr-mundo
$coderune forge apply criar-autenticacao-com-jwt
$coderune forge review criar-autenticacao-com-jwt
$coderune forge sync criar-autenticacao-com-jwt
$coderune forge archive criar-autenticacao-com-jwt
```

Refatorações pequenas e revisões continuam funcionando sem acionar Forge.

### Diretrizes operacionais no Forge

A CodeRune classifica o risco e mantém a cadeia `Requirement → AC-NNN → Task → TEST-ID → Evidence`. Evidências ficam resumidas nas próprias tasks; `evidence.md` é opcional para mudanças medium/high/critical quando o volume justificar. Isso preserva auditabilidade sem carregar logs ou contexto repetido. Durante `forge apply`, Ryze cria um **Context Pack** curto; Ornn implementa, especialistas revisam seu domínio e Sion registra resultados reais. `forge review` entrega a Viktor um pacote separado para o veredito independente.

## Estrutura

```text
coderune/
├── SKILL.md
├── README.md
├── THIRD_PARTY_NOTICES.md
├── agents/
│   ├── ryze.md
│   ├── velkoz.md
│   ├── lux.md
│   ├── hwei.md
│   ├── sona.md
│   ├── azir.md
│   ├── sett.md
│   ├── zilean.md
│   ├── swain.md
│   ├── dr-mundo.md
│   ├── malphite.md
│   ├── braum.md
│   ├── ornn.md
│   ├── sion.md
│   └── viktor.md
├── references/
│   ├── architecture.md
│   ├── commands.md
│   ├── craft.md
│   ├── engineering-references.md
│   ├── engineering-guidelines.md
│   ├── naming-clean-code.md
│   ├── openspec.md
│   ├── product-spec.md
│   ├── database.md
│   ├── performance.md
│   ├── traceability.md
│   ├── specialized-routes.md
│   ├── openspec-workflows/
│   │   ├── apply.md
│   │   ├── artifact-format.md
│   │   ├── explore.md
│   │   ├── propose.md
│   │   ├── review.md
│   │   ├── sync.md
│   │   ├── archive.md
│   │   └── update.md
│   ├── refactoring.md
│   ├── review.md
│   ├── security.md
│   ├── testing.md
│   └── ui-ux.md
└── templates/
    ├── forge-request.md
    ├── evidence-summary.md
    ├── refactor-plan.md
    └── review-report.md
```

Os arquivos em `agents/` definem os especialistas e suas regras de delegação.

Os arquivos em `references/` contêm as instruções técnicas internas e permanecem em inglês.

Os templates apresentados ao usuário ficam em português.

## Objetivo

O objetivo da CodeRune não é encontrar a maior quantidade possível de problemas nem reescrever todo o projeto.

O objetivo é identificar os problemas que realmente importam e melhorar o software com mudanças pequenas, seguras, verificáveis e justificadas.

## Comandos conversacionais

`$coderune help`, `craft`, `review`, `refactor`, os sete comandos do ciclo Forge e os atalhos `forge fix|secure|migrate|data|optimize|design|specify|clarify`. O catálogo completo, incluindo parâmetros, modos de execução e equivalentes slash, fica em `references/commands.md`.

## Slash commands

No Cursor e no Claude, os slash commands ficam visíveis pelo diretório `commands/`:

| Slash command | `$coderune` | Modo |
| --- | --- | --- |
| `/coderune-help` | `help` | ajuda/orquestração |
| `/coderune-craft` | `craft` | roteamento modular para skills Feature Flow |
| `/coderune-review` | `review` | Review geral |
| `/coderune-refactor` | `refactor` | Refactor |
| `/coderune-explore` | `forge explore` | Forge / Explore |
| `/coderune-propose` | `forge propose` | Forge / Propose |
| `/coderune-update` | `forge update` | Forge / Update |
| `/coderune-apply` | `forge apply` | Forge / Apply |
| `/coderune-forge-review` | `forge review` | Forge / Review independente |
| `/coderune-sync` | `forge sync` | Forge / Sync |
| `/coderune-archive` | `forge archive` | Forge / Archive |
| `/coderune-fix` | `forge fix` | Bug complexo |
| `/coderune-secure` | `forge secure` | Segurança e auth |
| `/coderune-migrate` | `forge migrate` | Migration e deploy |
| `/coderune-data` | `forge data` | Dados e banco |
| `/coderune-optimize` | `forge optimize` | Performance |
| `/coderune-design` | `forge design` | UI/UX |
| `/coderune-specify` | `forge specify` | Produto e spec |
| `/coderune-clarify` | `forge clarify` | Clareza, documentação e DX |
