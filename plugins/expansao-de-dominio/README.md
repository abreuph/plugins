# Expansão de Domínio

Skill orquestradora para análise técnica multidomínio com estágios progressivos.

## Subagentes e técnicas

- **Satoru Gojo — Muryō Kūsho (無量空処)**: arquitetura, contexto, fluxos, regras de negócio, integrações e visão sistêmica.
- **Sukuna — Fukuma Mizushi (伏魔御厨子)**: bugs, riscos, segurança, performance, edge cases, confiabilidade e análise adversarial.
- **Bestofriend — terceiro estágio**: ativado quando Gojo e Sukuna deixam uma divergência importante ou falta evidência decisiva.
  - **Yuji + Todo** trabalham sempre juntos: execução concreta + correlação tática de hipóteses.
- **Yuta — Copy** é separado do Bestofriend e atua como subagente independente para reutilizar/adaptar seletivamente técnicas de Gojo, Sukuna ou dos módulos já ativados.
- **Maki — Restrição Celestial** verifica independentemente evidências, escopo, contradições e risco residual sem repetir toda a análise.

## Módulos incluídos

- projeto/arquitetura;
- funcionalidade e negócio;
- infraestrutura/desempenho;
- banco de dados;
- branch/task/diff/RD;
- qualidade e riscos;
- segurança;
- testes e confiabilidade;
- APIs e integrações;
- dívida técnica/manutenibilidade.
- impacto de mudança, blast radius e rollback;
- capacidade de produto e decisões pendentes;
- documentação/contexto e configuração MCP;
- verificação independente de evidências.

## Modos

- `scan` — reconhecimento rápido;
- `deep` — análise aprofundada de um domínio;
- `duel` — Muryō Kūsho × Fukuma Mizushi;
- `bestofriend` — Yuji + Todo trabalhando juntos;
- `copy` — Yuta independente, copiando/adaptando uma técnica específica;
- `full-domain` — auditoria multidomínio progressiva.
- `impact` — impacto em código, dados, interfaces, testes, documentação e entrega;
- `capability` — intenção de produto transformada em capacidade analisável;
- `verify` — verificação independente por Maki.

A skill carrega módulos e subagentes sob demanda para reduzir consumo de contexto e evita duplicar análises.

## Scripts multiplataforma

A auditoria de sistema/Docker agora detecta a plataforma automaticamente:

```text
scripts/
├── collect-system-audit.py              # launcher automático
├── common/
│   ├── project_inventory.py              # Windows/Linux/macOS
│   └── sql_guard.py                      # Windows/Linux/macOS
├── linux/
│   └── collect-system-docker-audit.sh
├── macos/
│   └── collect-system-docker-audit.sh
├── windows/
│   └── collect-system-docker-audit.ps1
└── postgres/
    └── readonly-audit.sql                # PostgreSQL em qualquer SO
```

Uso recomendado:

```bash
python scripts/collect-system-audit.py --window 24h --samples 3
```

O launcher usa Linux, macOS ou Windows conforme o ambiente atual. No Windows ele chama PowerShell nativo; WSL não é necessário. Os caminhos antigos foram mantidos como wrappers para compatibilidade com a versão anterior da skill.

## Comandos conversacionais

`$dominio help`, `scan`, `deep`, `duel`, `bestofriend`, `copy`, `full-domain`, `impact`, `capability`, `verify`.

## Slash commands

No Cursor e no Claude, os slash commands ficam visíveis pelo diretório `commands/`:

| Slash command | `$dominio` | Modo |
| --- | --- | --- |
| `/dominio-help` | `help` | ajuda/orquestração |
| `/dominio-scan` | `scan` | Scan |
| `/dominio-deep` | `deep` | Deep |
| `/dominio-duel` | `duel` | Muryō Kūsho × Fukuma Mizushi |
| `/dominio-bestofriend` | `bestofriend` | Yuji + Todo |
| `/dominio-copy` | `copy` | Yuta / Copy |
| `/dominio-full` | `full-domain` | auditoria multidomínio |
| `/dominio-impact` | `impact` | impacto e blast radius |
| `/dominio-capability` | `capability` | capacidade de produto |
| `/dominio-verify` | `verify` | verificação independente com Maki |
