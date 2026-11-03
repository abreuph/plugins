---
name: sharingan-equivalence
description: Verificar independentemente a equivalência funcional entre uma origem autorizada e o destino após réplica ou transplante. Use para $sharingan verify, revisão de fidelidade ou quando testes verdes não bastarem para provar o comportamento. Não altera arquivos.
---

# Equivalência Sharingan

Use o subagente `shisui` para verificar equivalência funcional em modo somente leitura. O slash command desta skill é `/sharingan-verify`, não `/sharingan-equivalence`; não existe autorização implícita para corrigir divergências.

## Preparar evidências

Reúna somente o necessário:

- ref ou estado verificado da origem e do destino;
- ficha da funcionalidade com `REQ`, `INV` e `EVID`;
- plano de integração e decisões de adaptação;
- diff ou artefatos realmente entregues;
- `TEST-IDs`, comandos, exit codes e resultados;
- limitações e divergências já conhecidas.

Se o contrato comportamental não existir, use `sharingan-catalog` para produzi-lo antes de declarar equivalência. Se faltarem resultados executáveis, classifique a lacuna; não transforme `NOT RUN` em aprovação.

## Verificar

Compare comportamento, não semelhança de arquivos. Cubra:

- fluxo principal e resultados observáveis;
- regras, invariantes, rejeições e permissões;
- estados e transições;
- contratos de API, eventos, persistência e efeitos colaterais;
- interface e acessibilidade quando Tobi estiver ativado;
- divergências intencionais autorizadas.

O relatório termina com `EQUIVALENT`, `EQUIVALENT WITH GAPS`, `NOT PROVEN` ou `DIVERGENT`, seguido de evidências, risco residual e menor próximo passo.
