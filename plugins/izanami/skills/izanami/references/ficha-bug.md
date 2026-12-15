# Ficha de achado

Uma ficha por problema.

```
id:         IZ-001
origem:     bug | padrão | spec-duvidosa
severidade: crítica | alta | média | baixa
estado:     aberto | reproduzido | corrigido | bloqueado | não confirmado
critério:   requisito ou regra violada (arquivo da spec ou do projeto + trecho)
onde:       tela, rota, comando ou arquivo:linha
passos:     1. ... 2. ... 3. ...
esperado:   o que o critério pede
obtido:     o que aconteceu
evidência:  saída de comando, trecho de log, captura
repro:      comando do teste que falha (preenchido no passo 4)
causa:      preenchido no diagnóstico
correção:   diff resumido e teste adicionado
validação:  comandos rodados e resultado (linha de base antes e depois) e nota de qualidade
tentativas: número de correções tentadas
```

Severidade:
- crítica: perda de dados, falha de segurança, app não usável.
- alta: requisito central quebrado, sem contorno.
- média: requisito quebrado com contorno, ou regra do projeto violada de forma visível.
- baixa: desvio de padrão sem efeito no uso.

`spec-duvidosa` nunca é corrigida: vai ao relatório como pergunta.

Se for usar o `blue-team`, converta as fichas `reproduzido` em um relatório de testes falhando (o formato que o `tools/ingest.py` dele normaliza).
