# Remotion e apresentações React

Use esta rota quando o projeto já usa Remotion/React ou quando o usuário escolher Remotion.

## Descobrir a arquitetura real

Antes de editar, localize composições, registro de `Composition`, player, tipos, configuração de conteúdo, temas, assets e scripts de render. Se existir `src/presentation/README.md`, leia-o. Não presuma que os caminhos ou componentes abaixo existam em todo projeto.

No projeto que originou esta skill, a convenção era:

- conteúdo em `src/presentation/config/slides.ts`;
- tipos e `SlideDataMap` em `types.ts`;
- layouts em `slides/` registrados por `SlideComposition.tsx`;
- animações reutilizáveis em `animations/`;
- temas em `theme.tsx`;
- imagens em `public/presentation/`;
- navegação controlada por `hooks/usePresentationNavigation.ts`.

Reutilize essa arquitetura apenas quando ela estiver presente. Leia o README local antes de aplicar seus detalhes.

## Animação segura

- Derive animação de `useCurrentFrame()` e da taxa de quadros.
- Use `interpolate`, `spring` e funções determinísticas; aplique clamp nas animações de entrada.
- Não use CSS transitions/animations, `setInterval`, relógio de parede ou `Math.random()` no caminho de render. Use seed estável.
- Não invoque hooks dentro de loops ou `map`.
- Dê `zIndex` explícito às camadas sobrepostas e confira os contextos criados por `transform`.
- Deixe movimento ambiente sutil quando um slide puder permanecer indefinidamente na tela.
- Preserve a lógica de navegação existente salvo quando a mudança pedida for nela.
- Em apresentação interativa, respeite `prefers-reduced-motion`, mantenha foco visível e use controles semanticamente identificáveis.

## Vídeo completo com voz

1. Crie o roteiro e gere ou importe a voz antes de fechar a timeline.
2. Meça a duração real dos arquivos e derive a duração das sequências, evitando valores estimados pela quantidade de palavras.
3. Guarde mídia em diretório local versionável quando a licença permitir; use os mecanismos de asset do projeto, como `staticFile`, em vez de buscar mídia pela rede durante o render.
4. Inclua voz, música e efeitos em faixas separadas. Automatize volume ou prepare stems processados para que a música recue sob a fala.
5. Gere SRT ou VTT a partir da fala final e, se houver legendas visuais, mantenha o mesmo timing no componente de captions.
6. Registre uma composição de entrega com dimensões, fps e duração explícitos. Descubra o ID real antes de renderizar.
7. Use os scripts do projeto quando existirem; caso contrário, use a CLI Remotion instalada no próprio projeto.

Não faça TTS novamente em cada render. A voz e demais mídias devem estar resolvidas antes da composição ser executada.

## Verificação

- Rode a checagem de tipos e lint configurados pelo repositório.
- Abra o player e inspecione o início, o final das entradas e alguns segundos de permanência em cada slide.
- Para decks responsivos, confira pelo menos desktop 16:9, tablet retrato e celular em retrato e paisagem; nenhum slide deve depender de rolagem interna para revelar conteúdo essencial.
- Confira pelo menos um quadro de cada cena e os dois lados de cada transição.
- Renderize uma amostra curta antes do arquivo final quando o custo de render for relevante.
- Valide o contêiner final com a ferramenta disponível, como `ffprobe`: duração, resolução, fps, codec e presença de áudio.
- Escute trechos do começo, meio e fim; para uma entrega final, confira toda a fala e procure clipping, cortes de palavras e música excessiva.
- Registre comandos, exit codes e propriedades do arquivo final. Use `NOT RUN` para qualquer gate não executado.
- Em produção complexa, passe o render e as evidências a Jolyne; ative Joseph quando houver áudio, captions ou acessibilidade relevante.
