---
name: animated-slides
description: >-
  Cria e edita apresentações, slides e vídeos animados completos com Remotion ou HyperFrames, incluindo roteiro, storyboard, narração, trilha, efeitos sonoros, legendas, transições, preview e render final. Use para decks interativos, vídeos narrados, motion graphics e adaptações entre apresentação e vídeo.
---

# JoJoRemotion

Produza apresentações interativas ou vídeos animados prontos para entrega. Preserve a stack, a identidade visual e as convenções do projeto quando já existirem; em um projeto novo, escolha o formato e o framework pela entrega pedida.

## Escolher o modo

| Entrega | Direção |
| --- | --- |
| Deck navegável, apresentação ao vivo ou slides dentro de uma aplicação | Modo apresentação |
| MP4/WebM narrado, vídeo promocional, explicativo ou motion graphic | Modo vídeo completo |
| Projeto HyperFrames existente ou escolha explícita por HyperFrames | Rota HyperFrames |
| Projeto Remotion/React existente ou escolha explícita por Remotion | Rota Remotion |

Não migre um projeto existente entre frameworks sem pedido explícito. Se ambos forem viáveis em um projeto novo, prefira HyperFrames para vídeo completo e Remotion para uma apresentação React já integrada à aplicação.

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

Leia [references/remotion.md](references/remotion.md) antes de editar uma composição Remotion, um player React ou a arquitetura `src/presentation` descrita pela skill original.

## Rota HyperFrames

Leia [references/hyperframes.md](references/hyperframes.md) e use a skill `hyperframes` como ponto de entrada obrigatório. Deixe o roteador oficial escolher o workflow; esta skill define o resultado criativo, não substitui os contratos do HyperFrames.

Se `hyperframes` não estiver disponível, informe a limitação e siga com Remotion somente quando isso preservar a intenção do usuário.

## Qualidade obrigatória

- Animações determinísticas e reproduzíveis; nada que dependa de tempo de parede ou aleatoriedade sem seed.
- Texto legível no tamanho final, com margens seguras e quebras conferidas em todas as proporções pedidas.
- Voz inteligível, sem clipping; música e efeitos abaixo da narração, com fades e ducking quando necessário.
- Nenhum silêncio, tela vazia, flash de asset ausente ou corte abrupto não intencional.
- Duração, resolução, fps, canais de áudio e formato do arquivo conferidos após o render.
- Entrega acompanhada do caminho do projeto, do arquivo renderizado e de limitações que não puderam ser verificadas.

Para apresentação interativa, teste navegação, reinício, pausa, tela cheia e permanência em cada slide. Para vídeo, assista ou inspecione começo, transições, pontos médios e final, além de conferir a faixa de áudio inteira.
