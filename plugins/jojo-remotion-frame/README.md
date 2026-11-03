# Jojo Remotion Frame

Cria e edita apresentações e vídeos animados com Remotion ou HyperFrames, incluindo roteiro, storyboard, voz, áudio, captions, preview, render e verificação final.

## Agentes

- **JoJo — Star Platinum:** implementação complexa em Remotion e React.
- **DIO — The World:** implementação complexa em HyperFrames.
- **Jolyne Kujo — Stone Free:** verificação audiovisual independente.
- **Joseph Joestar — Hermit Purple:** áudio, captions e acessibilidade quando aplicáveis.

Edições pequenas permanecem diretas. JoJo e DIO não alteram os mesmos arquivos simultaneamente; Jolyne e Joseph revisam sem escrever.

## Modos internos

- `create` — produção nova;
- `edit` — alteração localizada;
- `adapt` — mudança de formato, proporção ou framework autorizada;
- `review` — revisão de roteiro, storyboard ou composição;
- `verify` — verificação independente do artefato final.

Os modos são conversacionais e a skill continua sendo a fonte principal. Os slash commands abaixo são shims de compatibilidade:

| Slash command | Modo | Agentes principais |
| --- | --- | --- |
| `/jojo-create` | `create` | JoJo ou DIO; Joseph/Jolyne quando aplicáveis |
| `/jojo-edit` | `edit` | execução direta; JoJo ou DIO se complexo |
| `/jojo-adapt` | `adapt` | JoJo e/ou DIO em handoff sequencial |
| `/jojo-review` | `review` | revisão somente leitura; Joseph quando aplicável |
| `/jojo-verify` | `verify` | Jolyne; Joseph quando aplicável |

## Uso

```text
Use $jojo-remotion-frame para criar um vídeo narrado em HyperFrames.
Use $jojo-remotion-frame no modo edit para corrigir o timing desta composição Remotion.
Use $jojo-remotion-frame no modo verify para revisar o render final.
/jojo-create um vídeo narrado em HyperFrames
/jojo-verify ./output/final.mp4
```

Serviços pagos ou que consumam créditos exigem autorização antes da geração. O plugin preserva mídia local, origem/licença de assets e evidências das verificações executadas.
