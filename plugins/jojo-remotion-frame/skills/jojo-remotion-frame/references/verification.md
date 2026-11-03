# Verificação audiovisual independente

Use com Jolyne antes de entregar produções complexas ou quando o usuário pedir revisão final. Edições localizadas não precisam desse registro completo.

## Registro proporcional

```text
SCENE-001 — cena, objetivo narrativo e duração
CLAIM-001 — alegação factual e fonte
ASSET-001 — mídia, origem/licença, versão e seed quando gerada
AUDIO-001 — voz, música, efeitos, duração e função
CHECK-001 — verificação, comando ou inspeção e resultado real
GAP-001   — item necessário ainda não verificado
```

## Gates

1. **Briefing e narrativa** — objetivo, público, sequência e chamada para ação quando aplicável.
2. **Visual** — frames representativos, todos os lados das transições, overflow, legibilidade, safe areas e assets ausentes.
3. **Áudio** — fala completa, sincronismo, clipping, cortes, música e efeitos abaixo da voz.
4. **Acessibilidade** — captions, transcript e critérios de `accessibility.md` quando aplicáveis.
5. **Artefato final** — duração, resolução, fps, codec, canais, tamanho e capacidade de reprodução.

Validação não executada é `NOT RUN`, nunca `PASS`. Teste de projeto, preview ou arquivo existente não prova sozinho que o render final está correto.

## Render com custo proporcional

- valide primeiro o frame, trecho ou cena que separa a hipótese;
- use preview ou amostra de baixa resolução antes do render completo quando houver custo relevante;
- não repita render caro sem mudança de composição, asset, configuração ou hipótese;
- em falha, preserve comando, exit code, trecho útil do log e menor reprodução antes de tentar novamente.
