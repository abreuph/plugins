# Padrões de código das correções

Toda correção do Izanami segue isto. Ordem de precedência quando houver conflito: regra explícita do projeto (`CLAUDE.md`, `DESIGN.md`, lint) > estilo do código vizinho > estas regras gerais.

## Antes de escrever
- Leia os arquivos vizinhos e copie o estilo: imports, tratamento de erro, nomes, layout, idioma da linguagem.
- Leia as regras do projeto que tocam o arquivo (por exemplo, regras de UI no `DESIGN.md` quando a correção mexe em tela).
- Procure uma função ou componente existente que já resolva antes de criar outro.

## Clean code
- **Menor mudança:** o diff mínimo que remove a causa raiz. Sem abstração especulativa, sem caminho morto, sem generalizar antes da hora.
- **Nomes:** dizem a intenção; sem abreviação obscura. Siga o vocabulário do código vizinho.
- **Funções:** uma responsabilidade, pequenas, fluxo legível de cima para baixo; sem aninhamento profundo (use retorno antecipado).
- **Erros:** nunca engolidos. Trate no ponto certo e com a mensagem do padrão do projeto.
- **Comentários:** só onde a intenção não é óbvia; explicam o porquê, não o quê. Sem blocos longos, sem código comentado.
- **Organização:** o código novo fica no módulo certo; arquivo ou função que cresce além do razoável é sinal de que está no lugar errado.
- **Sem alterações de carona:** não renomear, reformatar nem refatorar o que não é da correção.
- **Dependências:** não adicionar pacote novo para resolver um bug sem perguntar.

## Teste da correção
- O teste novo prova o comportamento, não trivialidades. Poucos testes objetivos valem mais que muitos rasos.
- Segue o layout e o estilo dos testes existentes. É adicionado, nunca substitui nem altera um existente.

## Verificação de qualidade (passo 6)
1. Rode as checagens oficiais do projeto sobre os arquivos mexidos (lint, formatação, tipos, clippy, `svelte-check` ou equivalentes).
2. Pontue a correção pelo rubric do `swe-loop` (`~/.claude/skills/swe-loop/rubrics/quality-rubric.md`): simplicidade, legibilidade, higiene de comentário, organização e estilo vizinho. Cada eixo precisa de 3 ou mais.
3. Se houver Python disponível, rode `swe-loop/tools/quality_check.py` nos arquivos mexidos. Ele mede com precisão em arquivos `.py`; em outras linguagens só mede tamanho de arquivo e comentários, então para elas dependa mais das checagens do projeto e do rubric. Sem Python, registre `NOT RUN`.
4. Reprovou em qualquer ponto: reverta só a correção e refaça.

## O que nunca entra numa correção
Silenciar lint, `@ts-ignore` ou `allow` para passar, desabilitar teste, mudar configuração do projeto, valores literais que o projeto proíbe, segredos ou credenciais no código.
