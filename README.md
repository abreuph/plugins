# Pedro Henrique Plugins

Marketplace pessoal de plugins e skills para desenvolvimento, análise e tarefas especializadas.
A estrutura segue o mesmo conceito do catálogo `river/plugins`, com um registro central e manifestos
compatíveis com diferentes plataformas.

## Plugins disponíveis

| Plugin | Descrição | Versão |
| --- | --- | --- |
| [Jojo Remotion Frame](plugins/jojo-remotion-frame) | Produção audiovisual com áudio, acessibilidade e verificação independente. | `0.5.1` |
| [CodeRune](plugins/coderune) | Revisão, refatoração e ciclo Forge/OpenSpec com especialistas. | `1.3.0` |
| [Expansão de Domínio](plugins/expansao-de-dominio) | Análise multidomínio com impacto e verificação independente. | `1.2.0` |
| [Sharingan](plugins/sharingan) | Transplante funcional com contratos e equivalência verificada. | `1.3.0` |
| [GetOverHere](plugins/get-over-here) | Operações Git seguras com Scorpion, backups, rebase e resolução de conflitos. | `0.1.0` |
| [Alquimia](plugins/alquimia) | Infraestrutura, deploy e operação segura de servidores com Edward. | `0.1.0` |
| [Ditto](plugins/ditto) | Clonagem, reconciliação e validação segura de dados entre ambientes. | `0.1.0` |
| [Baron](plugins/baron) | Análise de investimentos e planejamento patrimonial. | `0.1.2` |
| [OBruxo Sports Intelligence](plugins/obruxo-sports-intelligence) | Análise de futebol, basquete e mercados esportivos. | `0.1.2` |
| [Izanami](plugins/izanami) | Loop autônomo de QA com Itachi: explora, reproduz, corrige e valida. | `0.1.0` |

## Estrutura

```text
.
├── .agents/plugins/marketplace.json  # Marketplace do Codex
├── .antigravity/marketplace.json     # Google Antigravity
├── .bithub-plugin/marketplace.json   # Bithub
├── .claude-plugin/marketplace.json   # Claude Code
├── .cursor-plugin/marketplace.json   # Cursor
├── .gemini-plugin/marketplace.json   # Gemini
├── .github/workflows/validate.yml    # Validação contínua
├── plugins/                           # Plugins e skills
├── scripts/                           # Criação, sincronização e validação
└── registry.json                      # Fonte central de metadados
```

Cada plugin contém `plugin.json`, `.codex-plugin/plugin.json`, manifestos adicionais e uma ou mais
skills em `skills/<nome>/SKILL.md`.

## Validar antes de publicar

```bash
python3 scripts/sync_marketplaces.py
python3 scripts/validate_plugins.py
```

Também é recomendável revisar o resultado de `git status` e verificar se nenhum arquivo sensível foi
adicionado antes do push.

## Criar outro plugin

```bash
python3 scripts/new_plugin.py \
  meu-plugin \
  "Meu Plugin" \
  "Descrição objetiva do que o plugin faz e quando deve ser usado."

python3 scripts/validate_plugins.py
```

O gerador cria os manifestos básicos, a primeira skill, registra o plugin em `registry.json` e
sincroniza os catálogos.

## Instalação local no Codex

Depois de clonar o repositório, adicione a raiz como marketplace local e instale o plugin desejado:

```bash
codex plugin marketplace add "$PWD"
codex plugin add jojo-remotion-frame@personal
codex plugin add coderune@personal
codex plugin add expansao-de-dominio@personal
codex plugin add sharingan@personal
codex plugin add get-over-here@personal
codex plugin add alquimia@personal
codex plugin add ditto@personal
codex plugin add baron@personal
codex plugin add obruxo-sports-intelligence@personal
codex plugin add izanami@personal
```

Use uma nova conversa depois da instalação para carregar as skills instaladas.

## Outras plataformas

- Claude Code: adicione `https://github.com/abreuph/plugins.git` como marketplace.
- Bithub e Cursor: adicione `https://github.com/abreuph/plugins` nas configurações de plugins.
- Google Antigravity: valide ou instale diretamente um diretório em `plugins/<nome>`.

## Licenças e atribuições

O plugin `sharingan` tem autoria conjunta de Carsio e Pedro Henrique e é
mantido neste marketplace por Pedro Henrique. A origem e a licença declarada permanecem em
[THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

Antes de publicar o repositório, defina a licença aplicável ao conteúdo autoral que ainda não possui
uma licença explícita.
