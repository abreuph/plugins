# Ditto

Plugin para copiar, reconciliar e validar dados entre ambientes autorizados sem perder relacionamentos nem confundir origem e destino.

## Capacidades

- inventário e comparação de entidades, configurações, políticas e mapeamentos;
- clone pontual e reconciliação idempotente;
- geração de seeds e fixtures reproduzíveis;
- preservação de IDs, chaves estrangeiras e regras de domínio;
- mascaramento de dados pessoais e remoção de segredos;
- validação estrutural, semântica, de domínio e da aplicação;
- preparação de rollback proporcional ao risco.

## Uso

Use `$ditto` ou peça para copiar, espelhar, popular, migrar ou comparar dados entre ambientes. A origem é tratada como somente leitura por padrão, e qualquer escrita exige que o destino seja identificado por evidência.

Exemplo:

```text
Use $ditto para copiar os dados deste projeto de produção para meu ambiente local, mascarando dados pessoais e validando os indicadores finais.
```
