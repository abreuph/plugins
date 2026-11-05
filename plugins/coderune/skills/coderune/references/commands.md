# Comandos da CodeRune

Os comandos `$coderune` são atalhos conversacionais, não executáveis do shell. O texto explícito do usuário prevalece sobre os valores padrão. Nunca avance automaticamente para uma fase que exija nova autorização.

## Visão geral

| Comando | Finalidade |
| --- | --- |
| `$coderune help` | Lista modos, comandos, parâmetros e especialistas disponíveis. |
| `$coderune review <escopo>` | Revisa código, diff, arquivo, módulo, branch ou repositório. |
| `$coderune refactor <escopo>` | Planeja ou executa uma refatoração segura, conforme o pedido. |
| `$coderune craft <operação>` | Delega uma etapa modular à skill Feature Flow original. |
| `$coderune forge <fase>` | Conduz uma mudança pelo ciclo OpenSpec. |

## Craft

Craft não reimplementa as skills de destino. Cada comando abaixo carrega e segue integralmente o `SKILL.md` correspondente.

| Comando | Skill de destino | Uso |
| --- | --- | --- |
| `$coderune craft prd <feature>` | `create-prd` | Define WHAT e WHY de uma feature. |
| `$coderune craft bug <bug>` | `create-bug-report` | Documenta sintoma, reprodução e hipótese de causa. |
| `$coderune craft refactor-plan <refatoração>` | `create-refactor-plan` | Planeja melhoria interna sem alterar comportamento. |
| `$coderune craft techspec <feature ou pasta>` | `create-techspec` | Define HOW para uma feature que já possui PRD. |
| `$coderune craft tasks <pasta>` | `create-tasks` | Decompõe a especificação em tarefas aprováveis. |
| `$coderune craft execute <pasta opcional> <N>` | `execute-task` | Executa uma tarefa específica. |
| `$coderune craft execute <pasta opcional> all --sequential` | `execute-task` | Executa todas em ordem, cada uma em contexto limpo. |
| `$coderune craft execute <pasta opcional> all --sequential-inline` | `execute-task` | Executa todas no contexto atual. |
| `$coderune craft execute <pasta opcional> all --parallel` | `execute-task` | Executa tarefas independentes em worktrees isoladas. |
| `$coderune craft review <pasta>` | `review-feature` | Valida a implementação contra sua especificação e evidências. |

Os comandos diretos, como `$create-prd` e `$execute-task`, continuam válidos. Se a skill de destino não estiver instalada, pare e informe a dependência ausente; não improvise um formato substituto e não converta para Forge.

## Forge

### Ciclo principal

| Comando | Fase |
| --- | --- |
| `$coderune forge explore <ideia ou problema>` | Investiga e reduz ambiguidade sem implementar. |
| `$coderune forge propose <mudança>` | Cria proposta, delta specs, design quando necessário e tasks; depois para. |
| `$coderune forge update <mudança e decisão>` | Atualiza somente artefatos de planejamento. |
| `$coderune forge apply <mudança>` | Implementa tasks aprovadas e registra validação real. |
| `$coderune forge review <mudança>` | Executa revisão independente contra spec, diff, testes e evidências. |
| `$coderune forge sync <mudança>` | Mescla delta specs nas specs principais sem arquivar. |
| `$coderune forge archive <mudança>` | Arquiva somente após os gates de implementação, revisão e sync. |

### Atalhos especializados

| Comando | Especialidade principal |
| --- | --- |
| `$coderune forge fix <bug>` | Causa raiz, correção e regressão. |
| `$coderune forge secure <mudança>` | Segurança, autenticação e autorização. |
| `$coderune forge migrate <mudança>` | Dependências, runtime, migration e deploy. |
| `$coderune forge data <mudança>` | Schema, query, transação e integridade. |
| `$coderune forge optimize <meta ou regressão>` | Performance mensurável. |
| `$coderune forge design <mudança de UI/UX>` | Direção visual, interação, acessibilidade e revisão renderizada. |
| `$coderune forge specify <regra ou comportamento>` | Produto, regras de negócio e especificação. |
| `$coderune forge clarify <documentação ou DX>` | Clareza, naming, documentação e ergonomia. |

Um atalho seleciona domínio e agentes, mas continua respeitando `explore`, `propose`, `update`, `apply`, `review`, `sync` e `archive`. Ele não elimina planejamento ou autorização necessários.

## Especialistas opcionais

Use `--with <slug>` somente quando o especialista trouxer uma análise distinta e compatível com a fase:

```text
velkoz | lux | hwei | sona | azir | sett | zilean |
swain | dr-mundo | malphite | braum
```

O parâmetro não remove Ryze nem agentes obrigatórios, não amplia escopo e não transforma uma fase de leitura ou planejamento em implementação.

## Slash commands

| Slash command | Equivalente `$coderune` |
| --- | --- |
| `/coderune-help` | `help` |
| `/coderune-craft` | `craft` |
| `/coderune-review` | `review` |
| `/coderune-refactor` | `refactor` |
| `/coderune-explore` | `forge explore` |
| `/coderune-propose` | `forge propose` |
| `/coderune-update` | `forge update` |
| `/coderune-apply` | `forge apply` |
| `/coderune-forge-review` | `forge review` |
| `/coderune-sync` | `forge sync` |
| `/coderune-archive` | `forge archive` |
| `/coderune-fix` | `forge fix` |
| `/coderune-secure` | `forge secure` |
| `/coderune-migrate` | `forge migrate` |
| `/coderune-data` | `forge data` |
| `/coderune-optimize` | `forge optimize` |
| `/coderune-design` | `forge design` |
| `/coderune-specify` | `forge specify` |
| `/coderune-clarify` | `forge clarify` |
