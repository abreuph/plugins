# Módulo — verificação independente de evidências

Use com Maki ao final de análises materiais. Não reexecute toda a investigação.

## Registro mínimo

```text
EVID-001 — observação verificável e sua fonte
FIND-001 — conclusão sustentada por uma ou mais EVID
RISK-001 — cenário de falha, impacto e probabilidade quando inferível
TEST-001 — teste ou verificação capaz de confirmar/refutar
GAP-001  — informação necessária ainda não verificada
```

IDs são locais ao relatório. Use-os apenas quando melhorarem rastreabilidade; `scan` normalmente não precisa deles.

## Regras

- cada `FIND` material referencia evidência e contraevidência relevante;
- cada `RISK` informa cenário, impacto e condição de ocorrência;
- cada `TEST` descreve comportamento observável, comando/artefato e resultado real quando executado;
- cada `GAP` explica o que falta e como obter a evidência;
- arquivos existentes, contagem de testes ou CI verde não provam comportamento sozinhos;
- resultado não executado é `NOT RUN`, nunca `PASS`.

Maki emite somente `VERIFIED`, `VERIFIED WITH GAPS`, `INSUFFICIENT EVIDENCE` ou `CONTRADICTED`.
