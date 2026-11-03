# HyperFrames

Use esta rota para um projeto HyperFrames existente ou quando ele for o framework escolhido para a entrega.

## Contrato de integração

1. Carregue primeiro a skill `hyperframes` e siga o estado do projeto, a entrevista de intenção e o roteamento definidos por ela.
2. Para apresentação ou deck navegável, aceite o workflow de slideshow escolhido pelo roteador.
3. Para vídeo narrado, deixe o roteador selecionar o workflow adequado ao assunto; não force slideshow apenas porque a origem contém slides.
4. Antes de escrever HTML de composição, carregue `hyperframes-core`.
5. Carregue apenas os domínios necessários:
   - `hyperframes-creative` para direção, storyboard, roteiro, narração e beats;
   - `hyperframes-animation` e, quando necessário, `hyperframes-keyframes` para movimento;
   - `media-use` para voz, imagens, música, efeitos, captions e mídia congelada localmente;
   - `hyperframes-audio` para mixagem, fades, ducking, automação e processamento;
   - `hyperframes-cli` para validação, preview e render;
   - `hyperframes-registry` antes de construir manualmente um efeito ou tratamento nomeado.

Mídia gerada por serviço pago exige autorização e, quando possível, estimativa prévia. Congele o resultado local com origem, modelo/versão e seed disponíveis.

As instruções dessas skills prevalecem para sintaxe, comandos, instalação, uso disponível e lifecycle. Não copie contratos do HyperFrames para o projeto nem improvise comandos quando o workflow puder ser carregado.

## Entrega audiovisual completa

Uma solicitação de “vídeo completo”, “com voz” ou equivalente inclui, conforme o conteúdo:

- brief e estrutura narrativa;
- roteiro de voz e storyboard ou plano de cenas;
- composição animada com timing seek-safe;
- voiceover sincronizado;
- música e efeitos coerentes, com mixagem que preserve a inteligibilidade;
- legendas derivadas da voz final;
- preview visual e revisão do áudio;
- render final validado no formato solicitado.

Não trate uma trilha adicionada sobre slides como vídeo completo se ainda faltarem narrativa, sincronismo, mixagem, captions ou validação.

## Verificação

Siga `hyperframes-cli` para lint, check, preview e render. Antes da entrega, confira frames representativos de cada cena, todas as transições, o sincronismo da fala, as safe areas e as propriedades do arquivo final. Registre comandos e exit codes; relate como `NOT RUN` qualquer etapa não executada ou mídia provisória. Em produção complexa, passe o render e as evidências a Jolyne; ative Joseph quando houver áudio, captions ou acessibilidade relevante.
