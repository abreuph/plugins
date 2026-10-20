# Pedro Henrique Plugins

Marketplace pessoal de plugins e skills para desenvolvimento, análise e manutenção de software.
A estrutura segue o mesmo conceito do catálogo `river/plugins`, com um registro central e manifestos
compatíveis com diferentes plataformas.

## Plugins disponíveis

| Plugin | Descrição | Versão |
| --- | --- | --- |
| [JoJoRemotion](plugins/animated-slides) | Criação e edição audiovisual com especialistas em Remotion e HyperFrames. | `0.2.0` |
| [CodeRune](plugins/coderune) | Revisão de código, investigação, refatoração e fluxos OpenSpec. | `1.0.0` |
| [Expansão de Domínio](plugins/expansao-de-dominio) | Análise multidomínio de projetos, arquitetura, dados, infraestrutura e segurança. | `1.0.0` |
| [Sharingan](plugins/sharingan) | Catálogo, réplica e transplante seguro de funcionalidades autorizadas. | `1.2.2` |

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
codex plugin add animated-slides@personal
codex plugin add coderune@personal
codex plugin add expansao-de-dominio@personal
codex plugin add sharingan@personal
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
