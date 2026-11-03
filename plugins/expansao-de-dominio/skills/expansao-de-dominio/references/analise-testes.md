# Módulo — testes e confiabilidade

## Avaliar

- cobertura dos fluxos críticos, não só percentual;
- unitário vs integração vs ponta a ponta;
- casos de erro e borda;
- testes de autorização;
- persistência e migrações;
- contratos externos;
- concorrência/idempotência;
- retries/timeouts;
- testes flaky;
- fixtures excessivamente artificiais;
- assertions fracas;
- divergência entre teste e produção.

Identificar o teste mínimo que provaria ou refutaria cada hipótese crítica.

## Rastreabilidade

Quando a análise for material, registrar TEST-IDs estáveis, como `TEST-ORDER-001`, ligando requisito, regra, risco, bug ou contrato à evidência executável. Para cada TEST-ID, informar:

- estado: `missing`, `in progress`, `unverified`, `covered` ou `not applicable` com justificativa;
- comportamento observável e input representativo;
- nível: `unit`, `integration`, `contract`, `E2E` ou `smoke`;
- fronteira real ou simulada;
- arquivo/node do teste e comando executável;
- resultado real, exit code e lacunas.

Teste existente, contagem de casos ou CI verde não bastam. Verificar assertions, cenário real protegido e aderência ao runner oficial. Em contratos entre consumidor e provedor, exigir uma única fonte machine-readable e evidência do shape serializado real.
