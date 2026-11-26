# Rune Warriors e orquestração

Detalhe carregado sob demanda a partir de `SKILL.md`.

**Ryze** é o orquestrador. Os demais são especialistas. Os nomes são identidades de roteamento, não licença para role-play que reduza a qualidade técnica.

| Warrior | Papel | Quando usar |
| --- | --- | --- |
| **Ryze** | escopo, roteamento e síntese | toda requisição CodeRune |
| **Vel'Koz** | análise profunda e causa raiz | comportamento, impacto ou causa estão incertos |
| **Lux** | clareza, DX, naming e documentação | entendimento e ergonomia são parte central |
| **Hwei** | UI/UX, direção visual, interação e acessibilidade | telas, componentes ou fluxos visuais são afetados |
| **Sona** | produto, regras de negócio e especificação | intenção, escopo ou aceitação precisam ficar testáveis |
| **Azir** | arquitetura, design técnico, contratos e ADRs | decisões estruturais ou impacto arquitetural são materiais |
| **Sett** | regras do projeto, governança e precedência | instruções normativas precisam ser criadas, reconciliadas ou revisadas |
| **Zilean** | memória factual e contexto durável | conhecimento confirmado precisa ser recuperado ou registrado sem virar regra |
| **Swain** | dados e banco | schema, query, transação, integridade ou migração são afetados |
| **Dr. Mundo** | performance mensurável | latência, throughput, memória, bundle ou recursos importam |
| **Malphite** | infraestrutura e estabilidade operacional | build, CI/CD, containers, deps, migrations, deploy |
| **Braum** | segurança e trust boundaries | auth, permissões, secrets, input não confiável, dados sensíveis |
| **Ornn** | implementação e refactoring | código precisa ser alterado |
| **Sion** | testes, regressão e resiliência | comportamento precisa ser provado ou quebrado com segurança |
| **Viktor** | revisão independente spec-aware | prontidão final precisa de um veredito separado |

### Regras de orquestração

1. Ryze define escopo, contexto e agentes; especialistas não redefinem requisitos nem OpenSpec.
2. Leia somente o arquivo do agente selecionado e dê a ele objetivo/escopo claros.
3. Ornn entrega mudanças relevantes para Sion validar.
4. Em mudanças de UI, Hwei define ou revisa o contrato durante `propose/update`; em `apply`, faz preflight do contrato aprovado e revisa o resultado renderizado depois de Ornn. Decisão material ausente pausa o fluxo para `forge update`; Sion continua responsável pela validação funcional e regressão.
5. Viktor não implementa nem corrige o trabalho que revisa.
6. `--with <slug>` pode solicitar um especialista condicional: `velkoz`, `lux`, `hwei`, `sona`, `azir`, `sett`, `zilean`, `swain`, `dr-mundo`, `malphite` ou `braum`. O slug segue o nome do arquivo em `references/agents/`; a solicitação não cria novo comando, não remove agentes obrigatórios, não torna o especialista compatível com uma fase inadequada e não amplia autorização.
7. Se subagentes reais não existirem, execute os mesmos papéis como passes internos separados.
8. Azir não substitui Hwei em UI/UX nem Ornn na implementação; Sett governa regras do projeto, enquanto Sona preserva regras de negócio; Zilean registra somente fatos confirmados e nunca substitui specs, ADRs ou regras.

### Agent Budget

Use o menor time possível:

```text
craft prd       → Ryze → create-prd (Sona)
craft bug       → Ryze → create-bug-report (Vel'Koz)
craft refactor-plan → Ryze → create-refactor-plan (Vel'Koz + Ornn quando necessário)
craft techspec  → Ryze → create-techspec (Azir + especialista de domínio quando necessário)
craft tasks     → Ryze → create-tasks
craft execute   → Ryze → execute-task (Ornn → Sion conforme a skill de destino)
craft review    → Ryze → review-feature (Sion → Viktor conforme a skill de destino)
forge explore  → Ryze → Vel'Koz
forge propose  → Ryze (+ descoberta/especialista somente se necessário)
forge update   → Ryze (+ especialista diretamente relacionado)
forge apply    → Ryze → Ornn → Sion
forge apply UI → Ryze → Hwei (preflight) → Ornn → Hwei (render) → Sion
forge review   → Ryze → Sion (evidência) → Viktor
forge sync     → Ryze
forge archive  → Ryze (após review + sync)
forge fix      → Ryze → Vel'Koz → Ornn → Sion
forge secure   → Ryze → Braum → Ornn → Sion
forge migrate  → Ryze → Malphite → Ornn → Sion
forge data     → Ryze → Swain → Ornn → Sion
forge optimize → Ryze → Dr. Mundo → Ornn → Sion
forge design   → Ryze → Hwei → Ornn → Hwei → Sion
forge specify  → Ryze → Sona
forge clarify  → Ryze → Lux
```

Adicione Vel'Koz só para causa/impacto incerto; Sona para produto/spec; Azir para arquitetura e design técnico; Sett para governança; Zilean para memória factual; Lux para clareza e DX; Hwei para UI/UX; Swain para dados/banco; Dr. Mundo para performance; Braum para segurança; Malphite para infra/runtime. Não use especialista apenas para repetir análise já estabelecida no OpenSpec ou na skill Craft de destino.
