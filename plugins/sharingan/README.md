# Sharingan

Cataloga, replica, transplanta e verifica funcionalidades de um projeto autorizado. O icone do plugin e o olho do Sharingan.

Nao use para copiar software sem permissao ou contornar licencas.

Slash commands e skills tem nomes diferentes de proposito: agentes se perdem quando os dois coincidem.

## Skills

- `sharingan` — orquestra modos e comandos `$sharingan`
- `sharingan-catalog` — inventario e fichas de funcionalidades
- `sharingan-mirror` — replica completa e segura
- `sharingan-transplant` — compare, planeje e integre na stack do destino
- `sharingan-brand` — identidade, marca e identificadores
- `sharingan-validate` — testes, auditoria e qualidade
- `sharingan-equivalence` — equivalencia funcional baseada em evidencias

## Mangekyo Sharingan

Os subagentes formam juntos o **Mangekyo Sharingan**: cada olho observa uma parte diferente do problema e entrega apenas o contexto necessario para a proxima etapa.

## Subagentes

- `kakashi` — cataloga funcionalidades da origem
- `sasuke` — analisa a arquitetura do destino
- `madara` — planeja o transplante
- `obito` — mapeia identidade
- `itachi` — audita licencas e segredos
- `danzo` — executa o espelho ou o transplante
- `shisui` — verifica equivalencia funcional independentemente
- `tobi` — revisa UI, design system e acessibilidade quando aplicavel

## Comandos conversacionais

`$sharingan help`, `list`, `inspect`, `compare`, `plan`, `integrate`, `mirror`, `brand`, `validate`, `audit`, `verify`.

## Slash commands

No Cursor e no Claude, os slash commands equivalentes nao reutilizam o nome das skills:

| Slash command | `$sharingan` | Skill |
| --- | --- | --- |
| `/sharingan-help` | `help` | `sharingan` |
| `/sharingan-list` | `list` | `sharingan-catalog` |
| `/sharingan-inspect` | `inspect` | `sharingan-catalog` |
| `/sharingan-compare` | `compare` | `sharingan-transplant` |
| `/sharingan-plan` | `plan` | `sharingan-transplant` |
| `/sharingan-integrate` | `integrate` | `sharingan-transplant` |
| `/sharingan-clone` | `mirror` | `sharingan-mirror` |
| `/sharingan-rebrand` | `brand` | `sharingan-brand` |
| `/sharingan-check` | `validate` | `sharingan-validate` |
| `/sharingan-audit` | `audit` | `sharingan-validate` |
| `/sharingan-verify` | `verify` | `sharingan-equivalence` |
