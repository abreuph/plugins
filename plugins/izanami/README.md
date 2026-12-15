# Izanami

Plugin de QA autônomo para uma mudança já construída. Explora o app contra a spec, reproduz cada bug com um teste que falha, corrige só o código, valida com evidência e repete até uma rodada sem achados. Tem um único agente, o Itachi.

## Capacidades

- critério vindo da mudança OpenSpec ativa, de um alvo informado ou do diff da branch;
- exploração de critérios e caminhos infelizes, com console, rede e acessibilidade;
- ficha por achado, triagem e classificação em `bug`, `padrão` ou `spec-duvidosa`;
- reprodução mínima e teste vermelho antes de qualquer correção;
- correção na causa raiz, seguindo clean code e o estilo do código vizinho;
- validação com linha de base, rubric de qualidade e ataque adversário;
- estado do loop gravado fora do repositório e relatório final com veredito.

## Uso

Use `$izanami` depois de construir a mudança. Modos: `<alvo>`, `explorar`, `reproduzir <id>`, `corrigir`, `validar`, `status` e `parar`.

Nada é commitado nem vai para PR sem pedido. A skill nunca altera a spec nem enfraquece teste existente.

Exemplo:

```text
Use $izanami para rodar o loop de QA sobre a mudança OpenSpec ativa, com no máximo 3 rodadas.
```

A skill chama por nome outras skills de QA, como `qa-project-context`, `bug-reproduction`, `systematic-debugging`, `test-driven-development`, `swe-loop` e `verification-before-completion`. Se faltar uma, ela para e informa qual.
