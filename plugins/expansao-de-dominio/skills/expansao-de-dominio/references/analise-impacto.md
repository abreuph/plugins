# Módulo — impacto de mudança

Use para propostas, branches, diffs, migrações ou mudanças que possam atravessar módulos e contratos.

## Superfícies

1. **Código** — entrypoints, chamadores, consumidores, jobs e artefatos gerados.
2. **Dados** — schema, histórico, serialização, cache, migração e idempotência.
3. **Interfaces** — APIs, eventos, arquivos, CLIs e compatibilidade de consumidores.
4. **Testes** — critérios, TEST-IDs, contratos e regressões necessárias.
5. **Documentação** — specs, contratos, ADRs, runbooks e fontes da verdade afetadas.
6. **Entrega** — ordem de deploy, janela de compatibilidade, rollback, recuperação e efeitos irreversíveis.

Provar relações por imports, chamadas, rotas, schemas, configuração, geradores, Git e testes. Não inferir dependências apenas por nomes ou diretórios.

## Saída

Registrar impacto confirmado, impacto provável, consumidores não verificados, validação necessária, documentação afetada, rollback e qualquer efeito irreversível. Ausência de recuperação ou compatibilidade em mudança de alto risco é finding bloqueante, não detalhe opcional.
