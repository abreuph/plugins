# Arquivo de estado do loop

Caminho: `~/.claude/izanami-estado/<projeto>/estado.md`, fora do repositório. `<projeto>` é o nome da pasta do projeto. Crie a pasta se não existir. Nunca grave estado dentro do repositório.

Atualize ao fim de cada rodada. Releia no começo de cada rodada.

```
# Estado do Izanami: <mudança ou alvo>
projeto:        <caminho>
branch:         <branch de trabalho>
alvo:           <mudança OpenSpec, fluxo, tela ou módulo>
escopo:         <arquivos>
limite:         5
rodada:         <número da última rodada concluída>
situação:       em andamento | parado | concluído
veredito:       (vazio até o passo 8)

## Linha de base
comandos:       <os que rodam testes e checagens>
antes:          <resultado>
depois:         <resultado da última rodada>

## Critérios
<lista curta dos critérios do oráculo, com origem>

## Fichas
| id | origem | severidade | estado | tentativas | teste |
|----|--------|------------|--------|------------|-------|

## Histórico das rodadas
rodada N: achados novos X, corrigidos Y, linha de base <verde|vermelha>
```

Estados de ficha: `aberto`, `reproduzido`, `corrigido`, `bloqueado`, `não confirmado`, `spec-duvidosa`.
