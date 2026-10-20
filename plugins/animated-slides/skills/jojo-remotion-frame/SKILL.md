---
name: jojo-remotion-frame
description: >-
  Cria e edita apresentações, slides e vídeos animados completos com Remotion ou HyperFrames, incluindo roteiro, storyboard, narração, trilha, efeitos sonoros, legendas, transições, preview e render final. Use para decks interativos, vídeos narrados, motion graphics e adaptações entre apresentação e vídeo.
---

# JojoRemotionFrame

Produza apresentações interativas ou vídeos animados prontos para entrega. Preserve a stack, a identidade visual e as convenções do projeto quando já existirem; em um projeto novo, escolha o formato e o framework pela entrega pedida.

Esta skill é a orquestradora **JojoRemotionFrame**. Ela mesma executa alterações simples e localizadas. Para trabalhos complexos, escolhe apenas um especialista: **JoJo/Star Platinum**, o subagente Remotion, ou **DIO/The World**, o subagente HyperFrames. Não confunda a skill `$jojo-remotion-frame` com o subagente JoJo.

## Escolher o modo

| Entrega | Direção |
| --- | --- |
| Deck navegável, apresentação ao vivo ou slides dentro de uma aplicação | Modo apresentação |
| MP4/WebM narrado, vídeo promocional, explicativo ou motion graphic | Modo vídeo completo |
| Projeto HyperFrames existente ou escolha explícita por HyperFrames | Rota HyperFrames |
| Projeto Remotion/React existente ou escolha explícita por Remotion | Rota Remotion |

Não migre um projeto existente entre frameworks sem pedido explícito. Se ambos forem viáveis em um projeto novo, prefira HyperFrames para vídeo completo e Remotion para uma apresentação React já integrada à aplicação.

## Editar diretamente ou delegar

Faça diretamente uma alteração pequena e bem delimitada em projeto existente. Não inicie entrevista, não reconstrua o storyboard e não delegue apenas porque há vídeo envolvido.

Descubra primeiro o framework real pelas dependências, configurações e composições do projeto; a escolha explícita do usuário prevalece. Um pedido explícito por JoJo ou DIO seleciona o especialista correspondente somente quando ele for compatível com o framework. Se houver conflito, esclareça a intenção sem migrar implicitamente.

São edições diretas típicas:

- trocar texto, cor, fonte, imagem, áudio ou legenda;
- ajustar posição, escala, enquadramento, duração, volume ou velocidade;
- suavizar ou intensificar uma animação existente;
- remover, duplicar ou reordenar uma cena simples;
- corrigir overflow, safe area, sincronismo localizado ou erro evidente;
- executar preview, render ou validação já configurados.

Delegue quando houver criação de várias cenas, direção narrativa, sincronização extensa com voz, mixagem completa, mudança arquitetural, diagnóstico difícil, refatoração ampla ou conversão entre frameworks.

| Trabalho complexo | Especialista |
| --- | --- |
| Remotion, React, `@remotion/player`, composição por frames | **JoJo — Star Platinum** (`agents/jojo.md`) |
| HyperFrames, composição HTML, workflows, mídia e render pela CLI | **DIO — The World** (`agents/dio.md`) |

Antes de delegar, leia somente o arquivo do especialista escolhido. Dê a ele objetivo, escopo, arquivos relevantes, restrições e validação esperada. A skill principal preserva a decisão final e consolida a entrega.

Envie um pacote de contexto curto com: objetivo, framework, caminho do projeto, entrega esperada, arquivos relevantes, escopo exclusivo de escrita, inputs e assets, restrições visuais e de áudio, validação exigida, riscos e suposições conhecidas.

Não acione os dois especialistas sobre os mesmos arquivos ao mesmo tempo. Em uma conversão entre frameworks, use handoff sequencial: o especialista da origem analisa sem escrever e documenta timeline, assets e comportamento; depois o especialista do destino implementa a conversão em escopo definido. Se o ambiente não suportar subagentes, execute o mesmo papel como um passe interno.

## Antes de produzir

1. Leia `AGENTS.md`, README e documentação audiovisual do projeto.
2. Identifique público, objetivo, formato, duração aproximada, proporção, idioma, identidade visual, fontes factuais e arquivos fornecidos.
3. Pergunte somente pelo que muda materialmente a entrega. Se faltar apenas detalhe criativo, escolha uma direção coerente e registre a suposição.
4. Não invente números, funcionalidades, depoimentos ou alegações. Extraia conteúdo factual das fontes fornecidas.
5. Não acione serviço pago de voz, música, imagem ou vídeo sem autorização quando houver custo ou consumo de créditos.

## Fluxo compartilhado

1. Transforme o conteúdo em uma estrutura de cenas ou slides com uma ideia principal por unidade.
2. Defina hierarquia visual, ritmo, transições e movimento ambiente. Movimento deve esclarecer a narrativa, não competir com ela.
3. Para vídeo narrado, escreva o roteiro de voz antes de fechar a duração das cenas; sincronize entradas, destaques e cortes com a fala real.
4. Resolva e congele localmente imagens, fontes, voz, música e efeitos usados no render. Registre licenças ou origem quando aplicável.
5. Gere legendas sincronizadas para toda fala. Entregue arquivo separado quando o formato permitir e grave as legendas no vídeo apenas quando pedido ou necessário.
6. Faça preview, revise quadros representativos e corrija cortes, overflow, legibilidade, safe areas e sincronismo.
7. Renderize no formato solicitado e valide o arquivo final, não apenas o projeto-fonte.

## Rota Remotion

Leia [references/remotion.md](references/remotion.md) antes de editar uma composição Remotion, um player React ou a arquitetura `src/presentation` descrita pela skill original. Para trabalho complexo, leia também [agents/jojo.md](agents/jojo.md) e delegue ao JoJo/Star Platinum.

## Rota HyperFrames

Leia [references/hyperframes.md](references/hyperframes.md) e use a skill `hyperframes` como ponto de entrada obrigatório. Deixe o roteador oficial escolher o workflow; esta skill define o resultado criativo, não substitui os contratos do HyperFrames. Para trabalho complexo, leia também [agents/dio.md](agents/dio.md) e delegue ao DIO/The World.

Se `hyperframes` não estiver disponível, informe a limitação e siga com Remotion somente quando isso preservar a intenção do usuário.

## Qualidade obrigatória

- Animações determinísticas e reproduzíveis; nada que dependa de tempo de parede ou aleatoriedade sem seed.
- Texto legível no tamanho final, com margens seguras e quebras conferidas em todas as proporções pedidas.
- Voz inteligível, sem clipping; música e efeitos abaixo da narração, com fades e ducking quando necessário.
- Nenhum silêncio, tela vazia, flash de asset ausente ou corte abrupto não intencional.
- Duração, resolução, fps, canais de áudio e formato do arquivo conferidos após o render.
- Entrega acompanhada do caminho do projeto, do arquivo renderizado e de limitações que não puderam ser verificadas.

Para apresentação interativa, teste navegação, reinício, pausa, tela cheia e permanência em cada slide. Para vídeo, assista ou inspecione começo, transições, pontos médios e final, além de conferir a faixa de áudio inteira.
