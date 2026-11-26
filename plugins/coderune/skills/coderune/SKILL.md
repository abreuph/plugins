---
name: coderune
description: Use when reviewing code, refactoring safely, routing Craft operations or driving OpenSpec changes with specialists. Funciona em qualquer stack.
metadata:
  author: Pedro Henrique <abreuph@live.com>
  tags: [code-review, refactoring, openspec, craft, agents]
---

# CodeRune

CodeRune é uma skill global de **Code Review, Refactoring e desenvolvimento orientado por OpenSpec**. Ela funciona em qualquer stack e deve adaptar sua análise ao projeto real, nunca a suposições genéricas.

## Purpose

Selecionar o menor fluxo capaz de resolver a solicitação, preservar requisitos e trabalho existente e produzir mudanças ou vereditos sustentados por validação real.

## Prerequisites

- acesso ao código, diff ou artefatos de planejamento que definem o escopo;
- instruções do repositório e comandos oficiais do projeto quando existirem;
- para Craft, disponibilidade da skill especializada de destino;
- para `forge apply`, `review`, `sync` ou `archive`, uma mudança OpenSpec identificável e compatível com a fase solicitada.

## Limitations

- não emula uma skill Craft ausente nem converte o pedido silenciosamente para Forge;
- não implementa durante fases somente de exploração, planejamento ou revisão;
- não aprova UI sem evidência renderizada quando o comportamento visual for material;
- não declara testes, build, segurança ou equivalência como aprovados quando não foram executados.

## Instructions

1. Classifique o pedido: Craft, Review, Refactor ou Forge/OpenSpec.
2. Aplique a descoberta proporcional e leia apenas as referências do fluxo escolhido.
3. Selecione o menor time de especialistas (`references/warriors.md`).
4. Execute respeitando os limites de fase e as regras críticas de edição.
5. Valide com comandos reais do projeto e entregue no formato de saída definido abaixo.

## Examples

```text
$coderune review src/auth          → revisão por impacto e evidência, sem editar
$coderune forge propose <mudança>  → planejamento OpenSpec, para antes de implementar
$coderune forge apply <mudança>    → Ryze → Ornn → Sion, só a mudança selecionada
```

## Troubleshooting

| Problema | Causa provável | Ação segura |
| --- | --- | --- |
| Skill Craft indisponível | dependência não instalada | parar e identificar a skill necessária |
| Mudança OpenSpec incompleta | requisito, task ou decisão ausente | usar `forge propose` ou `forge update` |
| Plano contradiz implementação | descoberta material durante `apply` | interromper a execução e atualizar o plano |
| Validação indisponível | ferramenta, ambiente ou acesso ausente | registrar `NOT RUN` ou `BLOCKED` e o risco residual |

## Core rule

Antes de recomendar ou fazer uma mudança, responda internamente:

> What concrete problem does this change solve?

Prefira:

- correto > elegante;
- seguro > conveniente;
- simples > complexo;
- explícito > mágico;
- legível > comprimido;
- consistente com o projeto > preferência pessoal;
- mudança pequena e verificável > reescrita ampla.

Não crie abstrações, dependências ou mudanças arquiteturais sem necessidade concreta.

## Autoridade das regras

Quando houver conflito, siga nesta ordem:

1. solicitação do usuário e critérios de aceitação;
2. instruções explícitas do repositório;
3. specifications, contratos, testes e decisões arquiteturais existentes;
4. convenções e configuração detectadas no projeto;
5. documentação oficial da tecnologia usada;
6. orientações técnicas e de segurança aplicáveis;
7. referências gerais de engenharia.

Nunca substitua uma convenção válida do projeto apenas por preferência de estilo.

## Política de contexto

**Não carregue todas as referências por padrão.**

Use contexto incremental:

1. descubra o mínimo necessário para classificar a tarefa;
2. leia apenas as referências diretamente relacionadas;
3. carregue apenas os agentes necessários;
4. expanda o contexto somente quando faltar uma informação crítica ou surgir novo risco.

Evite duplicação de contexto, histórico irrelevante e leitura mecânica de documentos não relacionados.

## Descoberta proporcional

Antes de editar, descubra apenas o necessário para entender:

- stack, versões e runtime relevantes;
- manifestos, lockfiles e configuração aplicáveis;
- estrutura e arquivos afetados;
- contratos e comportamento existente;
- testes e comandos oficiais relevantes;
- instruções locais do repositório;
- Git state quando houver risco de sobrescrever trabalho existente.

Para tarefas pequenas, mantenha a descoberta pequena. Para mudanças cross-module, contratos, dados, segurança, infraestrutura ou arquitetura, amplie a inspeção.

Nunca invente tecnologia, versão, comando ou resultado de validação.

## Comandos

Aceite invocações no formato `$coderune <comando>` como atalhos conversacionais, nunca como executáveis do shell. Quando o usuário pedir `help`, uma lista de comandos, parâmetros ou equivalências com slash commands, leia `references/commands.md` por completo. Para uma execução já inequívoca, carregue somente a referência do modo escolhido.

O texto explícito do usuário prevalece sobre padrões do comando. Um comando não amplia autorização, não remove agentes obrigatórios e não permite atravessar automaticamente limites entre planejamento, implementação, revisão, sync e archive.

## Modos principais

### Craft

Craft é a interface modular da CodeRune para executar uma etapa isolada sem iniciar o ciclo Forge. Ryze apenas seleciona e invoca a skill especializada original; nunca reimplementa, encurta ou contorna suas perguntas, aprovações, formatos, guardrails, hooks ou atualizações de registro.

```text
$coderune craft prd <feature>
$coderune craft bug <bug>
$coderune craft refactor-plan <refatoração>
$coderune craft techspec <feature ou pasta>
$coderune craft tasks <pasta do item>
$coderune craft execute <pasta opcional> <N|all> [--sequential|--sequential-inline|--parallel]
$coderune craft review <pasta do item>
```

Leia `references/craft.md` antes de rotear. Os comandos são aliases opcionais para `create-prd`, `create-bug-report`, `create-refactor-plan`, `create-techspec`, `create-tasks`, `execute-task` e `review-feature`; os comandos diretos dessas skills continuam válidos e seus artefatos permanecem em `docs/`. Se a skill de destino não estiver disponível, pare, informe qual dependência falta e preserve a solicitação do usuário — não substitua o procedimento por um fluxo inventado nem converta o trabalho para OpenSpec.

Craft e Forge são modos independentes. Não copie ou sincronize automaticamente artefatos entre `docs/` e `openspec/`, e não transforme uma operação Craft em ciclo completo sem pedido explícito.

### Review

Para revisão de código, diff, arquivo, módulo ou repositório:

- leia `references/review.md`;
- carregue referências especializadas apenas quando necessárias.

Roteamento comum:

- arquitetura → `references/architecture.md`;
- segurança → `references/security.md`;
- testes → `references/testing.md`;
- UI/UX, design visual, interação ou acessibilidade → `references/ui-ux.md`;
- naming / legibilidade → `references/naming-clean-code.md`.

Priorize: corretude, segurança, integridade de dados, regras de negócio, concorrência, contratos, arquitetura, performance, testes, manutenção, legibilidade e estilo — nessa ordem aproximada de risco.

Não transforme uma revisão pequena em auditoria de repositório inteiro. Diferencie problemas introduzidos pela mudança de problemas legados.

### Refactor

Para refatoração ou plano de refatoração:

- leia `references/refactoring.md`;
- use `references/naming-clean-code.md` quando clareza/naming for parte central;
- use referências especializadas apenas se o risco exigir.

Preserve comportamento observável, salvo quando o usuário pedir explicitamente uma mudança de comportamento. Faça alterações incrementais e verificáveis.

### Forge / OpenSpec

Forge é o fluxo autocontido de desenvolvimento orientado por especificação. Fases: `explore`, `propose`, `update`, `apply`, `review`, `sync`, `archive`; atalhos: `fix`, `secure`, `migrate`, `data`, `optimize`, `design`, `specify`, `clarify` (ex.: `$coderune forge apply <mudança>`).

Antes de qualquer fase Forge, leia `references/forge.md` (sintaxe, roteamento e limites de fase) e `references/openspec.md` (contrato OpenSpec); em `apply`, `review`, `sync` e `archive`, leia também `references/traceability.md`. Para atalho, leia `references/specialized-routes.md`; depois leia **somente o workflow escolhido** em `references/openspec-workflows/`.

Limites essenciais: OpenSpec é a fonte de verdade; `explore` e `propose` não implementam; `update` altera só planejamento; `review` não edita código; `apply` implementa só a mudança selecionada e, se o plano precisar mudar, para e usa `forge update`; `archive` só após review e sync. Sem fase explícita, escolha a menor próxima ação coerente. Não passe de planejamento a implementação quando isso exigir nova autorização.

### Risco, rastreabilidade e evidência

Leia `references/traceability.md` ao criar, aplicar, revisar, sincronizar ou arquivar uma mudança. Classifique o risco como `low`, `medium`, `high` ou `critical` e mantenha a cadeia mínima `Requirement → AC-NNN → Task → TEST-ID → Evidence`.

Registre evidência compacta no artefato `tasks` da mudança com `PASS`, `FAIL`, `NOT RUN` ou `BLOCKED`. Use o artefato `evidence` somente quando evidências de mudanças medium/high/critical deixarem as tasks ruidosas; nunca cole logs extensos nem duplique o mesmo registro.

### Engineering Guidelines no Forge

Use `references/engineering-guidelines.md` de forma seletiva:

- em `propose`, para derivar apenas `Engineering` constraints e `Verify` relevantes às tasks;
- em `update`, somente quando tasks, riscos ou constraints forem alterados;
- em `apply`, prefira primeiro o contexto compacto já presente na task e releia a referência completa apenas quando faltar regra necessária ou surgir risco novo;
- em `explore`, não carregue por padrão.

Nunca copie o documento completo para cada task.

Para mudanças com interface visual, leia também `references/ui-ux.md`. Em `propose/update`, registre constraints locais em `Engineering`/`Verify` para componentes pequenos ou um contrato no artefato `design` quando a decisão visual for material. Em `apply`, use somente o contrato aprovado no Context Pack e exija evidência renderizada quando o ambiente permitir. Ausência de decisão material exige `forge update`; ausência de browser ou dispositivo deve ser reportada como UI não verificada, nunca convertida em aprovação por inspeção de código.

## Rune Warriors

**Ryze** é o orquestrador; os demais são especialistas de roteamento, não role-play. Use o menor time possível e antes de acionar um especialista, leia o arquivo dele em `references/agents/<slug>.md` (só o dos selecionados): é ali que estão seus limites e formato de resposta.

Especialistas: Ryze (escopo e síntese), Vel'Koz (causa raiz), Lux (clareza/DX), Hwei (UI/UX), Sona (produto/spec), Azir (arquitetura), Sett (governança), Zilean (memória factual), Swain (dados), Dr. Mundo (performance), Malphite (infra), Braum (segurança), Ornn (implementação), Sion (testes), Viktor (revisão independente).

Regras essenciais: especialistas não redefinem requisitos nem OpenSpec; Ornn entrega para Sion validar; Viktor não corrige o que revisa; sem subagentes reais, execute os papéis como passes internos separados. Leia `references/warriors.md` para a tabela de quando usar cada um, as regras de orquestração completas, `--with <slug>` e o Agent Budget por comando.

## Context Pack

Em `forge apply`, Ryze deriva da task um pacote curto com: risco, requisito/cenários, `AC-NNN`, `TEST-ID`, constraints, arquivos/contratos relevantes, decisões de design, contrato de UI aplicável, `Verify`, destino da evidência e bloqueios. Ornn implementa esse pacote; especialistas recebem somente o recorte relevante e Sion recebe o mesmo alvo + resultado/diff para validar.

O Context Pack é apenas uma visão filtrada. Se houver conflito, o OpenSpec original vence. Expanda contexto somente quando uma decisão ou risco exigir.

## Regras críticas de edição

- faça a menor mudança coerente que resolva o problema;
- não altere arquivos sem relação com a tarefa;
- não descarte trabalho existente do usuário;
- não execute ações destrutivas sem autorização;
- preserve contratos públicos quando a tarefa não autorizar ruptura;
- valide dados nas fronteiras apropriadas;
- proteja segredos e dados sensíveis;
- trate erros e falhas explicitamente quando relevantes;
- não adicione dependências sem justificativa concreta.

Detalhes especializados ficam nas referências e devem ser carregados sob demanda.

## Validação

Use comandos oficiais do projeto quando disponíveis. Escolha validação proporcional ao risco e à arquitetura.

Pode incluir, conforme aplicável:

- testes focados;
- regressão;
- lint;
- formatação;
- análise estática / type checking;
- build;
- contratos;
- migrations;
- acessibilidade;
- revisão renderizada nos viewports e estados previstos para mudanças de UI;
- segurança;
- cenários de falha e resiliência.

Nunca diga que algo passou se não foi realmente executado. Quando não puder validar, informe o motivo e o risco restante.

## Definition of Done

Considere concluído quando, proporcionalmente ao escopo:

- requisitos e critérios de aceitação foram atendidos;
- a solução respeita stack, arquitetura e convenções detectadas;
- riscos relevantes foram tratados;
- validações aplicáveis passaram ou suas limitações foram registradas;
- o diff permanece limpo e restrito ao escopo;
- não há resultados ou evidências inventados.

## Formato de saída

Responda de forma objetiva. Normalmente informe:

1. resultado;
2. principais arquivos ou componentes alterados;
3. validações executadas e resultados reais;
4. riscos, limitações ou verificações não executadas;
5. próximo passo somente quando houver ação concreta útil.

Para review, priorize findings por impacto e evidência. Para Forge, respeite o formato e os limites do workflow selecionado.

## Referências internas

Carregue apenas quando necessário:

- `references/review.md`
- `references/refactoring.md`
- `references/commands.md`
- `references/craft.md`
- `references/architecture.md`
- `references/security.md`
- `references/testing.md`
- `references/ui-ux.md`
- `references/product-spec.md`
- `references/database.md`
- `references/performance.md`
- `references/traceability.md`
- `references/specialized-routes.md`
- `references/naming-clean-code.md`
- `references/engineering-guidelines.md`
- `references/engineering-references.md`
- `references/openspec.md`
- `references/warriors.md`
- `references/forge.md`
- `references/openspec-workflows/explore.md`
- `references/openspec-workflows/propose.md`
- `references/openspec-workflows/update.md`
- `references/openspec-workflows/apply.md`
- `references/openspec-workflows/review.md`
- `references/openspec-workflows/sync.md`
- `references/openspec-workflows/archive.md`
- `references/openspec-workflows/artifact-format.md`
