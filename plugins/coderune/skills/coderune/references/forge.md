# Forge / OpenSpec: comandos, roteamento e limites de fase

Detalhe carregado sob demanda a partir de `SKILL.md`.

## Forge / OpenSpec

Forge é o fluxo autocontido de desenvolvimento orientado por especificação da CodeRune.

Fluxos principais suportados:

```text
$coderune forge explore <idea ou problema>
$coderune forge propose <mudança a planejar>
$coderune forge update <mudança e nova decisão>
$coderune forge apply <mudança existente>
$coderune forge review <mudança implementada>
$coderune forge sync <mudança validada>
$coderune forge archive <mudança concluída>
```

Atalhos especializados:

```text
$coderune forge fix <bug>
$coderune forge secure <mudança de segurança ou auth>
$coderune forge migrate <migration, dependência ou deploy>
$coderune forge data <mudança de dados ou banco>
$coderune forge optimize <meta ou regressão de performance>
$coderune forge design <mudança de UI/UX>
$coderune forge specify <regra de produto ou spec>
$coderune forge clarify <clareza, documentação ou DX>
```

Leia `references/openspec.md`. Para um atalho, leia `references/specialized-routes.md`; quando ele selecionar uma fase formal, leia também **somente o workflow escolhido** em `references/openspec-workflows/`.

Roteamento:

- `explore` → investigar, comparar opções e reduzir ambiguidade sem implementar;
- `propose` → criar ou completar planejamento OpenSpec;
- `update` → revisar artefatos existentes sem editar código da aplicação;
- `apply` → implementar uma mudança planejada.
- `review` → executar revisão independente e spec-aware, sem editar;
- `sync` → mesclar delta specs nas specs principais, sem arquivar;
- `archive` → arquivar somente uma mudança concluída, revisada e sincronizada.
- `fix|secure|migrate|data|optimize|design|specify|clarify` → selecionar domínio/agentes e então respeitar a fase Forge aplicável.

Se o usuário disser apenas `forge`, escolha a menor próxima ação coerente. Use `explore` para incerteza material, `propose` para uma mudança nova já clara, `update` quando uma decisão nova altera um plano existente, `apply` para implementar, `review` para decidir prontidão, `sync` para atualizar as specs principais e `archive` para encerrar o ciclo.

## OpenSpec Authority

No Forge, **OpenSpec é a fonte de verdade**. Sona ajuda a tornar intenção e aceitação explícitas; Ryze filtra contexto; Ornn implementa o requisito/task aprovado; Sion valida; Viktor revisa independentemente. Especialistas podem apontar riscos, mas não alterar silenciosamente escopo ou comportamento. Se o plano precisar mudar, interrompa `apply` e use `forge update`.

Otimize releituras e contexto irrelevante — nunca requisitos, critérios de aceitação ou decisões relevantes.

## Limites de fase

- `explore` não implementa código;
- `propose` cria planejamento e para;
- `update` altera apenas artefatos de planejamento;
- `apply` implementa apenas a mudança selecionada;
- `review` é somente leitura para código/planejamento, não corrige o que julga e pode gravar apenas o artefato `review` de veredito da mudança;
- `sync` altera apenas specs principais e mantém a mudança ativa;
- `archive` apenas move uma mudança que passou pelos gates;
- não passe de planejamento para implementação no mesmo fluxo quando isso exigir nova autorização do usuário.
