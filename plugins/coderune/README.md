# CodeRune

**CodeRune** é uma skill global para **Code Review, Refactoring seguro e desenvolvimento orientado por especificações no modo Forge**.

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
- revisão de testes.
- `forge explore` para investigar uma ideia sem implementar;
- `forge propose` para criar proposta, specs, design e tarefas;
- `forge update` para revisar o planejamento;
- `forge apply` para implementar as tarefas;

## Subagentes CodeRune

A CodeRune agora organiza análises e mudanças por um pequeno time de especialistas. **Ryze** é o orquestrador e chama somente os guerreiros necessários para cada tarefa:

| Guerreiro | Responsabilidade |
| --- | --- |
| **Ryze** | orquestração, escopo e síntese final |
| **Vel'Koz** | análise profunda, rastreamento e causa raiz |
| **Lux** | clareza, naming, documentação, DX e ergonomia |
| **Malphite** | build, infraestrutura, dependências, migrations e estabilidade |
| **Braum** | segurança, auth, permissões, secrets e trust boundaries |
| **Ornn** | implementação, refatoração e `forge apply` |
| **Sion** | testes, regressão, edge cases e resiliência |

A CodeRune **não chama todos por padrão**. O Ryze seleciona o menor conjunto que ajude a resolver o problema. Se o ambiente não suportar subagentes reais, os mesmos papéis são executados como passes internos.

Exemplos:

```text
bug complexo        → Ryze → Vel'Koz → Ornn → Sion
mudança de auth     → Ryze → Braum → Ornn → Sion
melhoria de DX      → Ryze → Lux → Ornn
migration/deploy    → Ryze → Malphite → Ornn → Sion
```

Os contratos detalhados estão em `agents/`.

## Forge e OpenSpec

A CodeRune inclui dentro da própria pasta os fluxos OpenSpec principais para explorar, propor, atualizar e aplicar mudanças.

Não é necessário instalar plugin, skills `openspec-*`, CLI OpenSpec, Node.js ou qualquer dependência adicional. Se o CLI já existir no projeto, ele pode ser usado apenas como validação opcional.

Para compartilhar, copie a pasta completa `coderune` para o diretório de skills do outro usuário. No Windows, normalmente:

```text
C:\Users\<usuario>\.codex\skills\coderune
```

Depois disso, a skill pode ser chamada, por exemplo, com:

```text
$coderune forge propose criar autenticação com JWT
$coderune forge apply criar-autenticacao-com-jwt
```

Refatorações pequenas e revisões continuam funcionando sem acionar Forge.

### Diretrizes operacionais no Forge

A CodeRune inclui `references/engineering-guidelines.md`, derivado das diretrizes operacionais de desenvolvimento. Durante `forge propose`, cada task recebe apenas as restrições de engenharia relevantes e uma forma concreta de validação. O documento completo não é copiado para cada task, evitando duplicação de contexto e consumo desnecessário de tokens. Durante `forge apply`, Ornn usa esse contexto compacto e Sion valida contra os requisitos, os critérios de verificação e a definição de pronto aplicável.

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
│   ├── malphite.md
│   ├── braum.md
│   ├── ornn.md
│   └── sion.md
├── references/
│   ├── architecture.md
│   ├── engineering-references.md
│   ├── engineering-guidelines.md
│   ├── naming-clean-code.md
│   ├── openspec.md
│   ├── openspec-workflows/
│   │   ├── apply.md
│   │   ├── artifact-format.md
│   │   ├── explore.md
│   │   ├── propose.md
│   │   └── update.md
│   ├── refactoring.md
│   ├── review.md
│   ├── security.md
│   └── testing.md
└── templates/
    ├── forge-request.md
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

`$coderune help`, `review`, `refactor`, `forge explore`, `forge propose`, `forge update`, `forge apply`.

## Slash commands

No Cursor e no Claude, os slash commands ficam visíveis pelo diretório `commands/`:

| Slash command | `$coderune` | Modo |
| --- | --- | --- |
| `/coderune-help` | `help` | ajuda/orquestração |
| `/coderune-review` | `review` | Review |
| `/coderune-refactor` | `refactor` | Refactor |
| `/coderune-explore` | `forge explore` | Forge / Explore |
| `/coderune-propose` | `forge propose` | Forge / Propose |
| `/coderune-update` | `forge update` | Forge / Update |
| `/coderune-apply` | `forge apply` | Forge / Apply |
