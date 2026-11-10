---
name: get-over-here
description: >-
  Executa operações Git de ponta a ponta com diagnóstico, backups, commits,
  branches, remotos, stash, cherry-pick, reset, revert, tags, rebase, merge,
  reorganização de branches, resolução de conflitos e recuperação via reflog.
  Use quando o usuário pedir uma operação Git, mencionar Get Over Here ou
  Scorpion, ou precisar mover mudanças entre branches com segurança.
---

# Get Over Here

Delegue a execução ao subagente `scorpion` quando a plataforma oferecer subagentes. Passe o pedido do usuário sem reescrevê-lo, acrescente apenas o repositório, a branch atual e os remotos já confirmados, aguarde a conclusão e consolide o resultado. Se subagentes não estiverem disponíveis, siga diretamente estas instruções.

## Fluxo obrigatório

1. Comece com diagnóstico somente leitura proporcional ao pedido: `git status --short --branch`, `git branch -vv`, histórico relevante, `git stash list`, `git remote -v` e reflog quando ele puder mudar a decisão. Em trabalhos com front e back, diagnostique cada repositório separadamente.
2. Preserve alterações existentes e não inclua trabalho não relacionado. Nunca presuma que uma árvore suja pode ser descartada.
3. Antes de reescrever histórico, crie `backup/<branch>-<AAAAMMDD-HHMMSS>` no `HEAD` atual. Guarde alterações não commitadas com `git stash push -u -m "<motivo>"` somente quando isso for necessário para a operação e informe o nome do stash.
4. Exija confirmação imediatamente antes de qualquer `push`, reescrita de histórico já publicado, `reset --hard`, `clean -fd`, `branch -D`, `stash drop/clear`, descarte de arquivo com `restore`/`checkout`, exclusão de tag remota, `reflog expire` ou `gc --prune`. Mostre o comando exato, o alvo e o efeito.
5. Nunca use `--no-verify`, não altere `git config` e não troque o remoto de publicação sem solicitação explícita. Prefira `--force-with-lease` a `--force` e nunca force push em `main`, `master` ou `develop`.
6. Use somente `user.name` e `user.email` já configurados. Não acrescente coautor, assinatura, trailer de ferramenta ou menção a automação em commits, tags, issues, merge requests ou pull requests.
7. Valide o resultado com os testes ou checks relevantes, `git status --short --branch` e histórico resumido. Relate comandos materiais, backups, stashes, validações e pendências.

## Operações

### Inspeção e recuperação

Use conforme necessário: `status`, `log`, `diff`, `show`, `blame`, `shortlog`, `reflog`, `branch -vv`, `merge-base`, `range-diff`, `cherry -v`, `grep`, `bisect`, `fsck` e `count-objects -vH`.

Para recuperar um commit, encontre o SHA no reflog e crie primeiro uma referência não destrutiva, por exemplo `git branch recover/<nome> <sha>`. Não mova uma branch existente até confirmar o alvo.

### Commits, branches e remotos

- Prefira staging explícito; use `git add -p` somente em ambiente interativo controlado.
- Suporte `commit`, `amend`, `fixup`, `revert` e `cherry-pick`; use `cherry-pick -x` apenas quando solicitado ou exigido pelo projeto.
- Para desfazer staging, prefira `git restore --staged`.
- Antes de `pull` ou `push`, confirme o remoto, o upstream e a divergência local/remota. `fetch --prune` é permitido; publicação exige confirmação.
- Suporte criação, renomeação e comparação de branches, tags anotadas, worktrees e submódulos. Não crie worktree ou branch temporária quando as regras locais proibirem.

### Stash e reset

Antes de aplicar um stash, inspecione `git stash show -p stash@{N}` e compare seu impacto com a árvore atual. Prefira `apply` quando a preservação do stash for útil; `pop` só quando a remoção após sucesso for intencional.

`reset --soft` e `reset --mixed` ainda podem alterar o estado preparado: explique o efeito antes de executar. `reset --hard` sempre exige confirmação e uma referência de recuperação.

### Rebase

- Rebase simples: `git rebase <base>`.
- Atualização rastreável: faça `fetch`, inspecione a divergência e então rebaseie sobre a referência remota apropriada.
- Branch filha sobre uma base reescrita: registre os SHAs antigos e use `git rebase --onto <nova-base> <base-antiga> <branch-filha>`.
- Autosquash: crie `fixup!` e use `GIT_SEQUENCE_EDITOR=true git rebase -i --autosquash <base>` quando a ordem gerada já estiver comprovadamente correta. Para outra ordem, gere e revise explicitamente a todo list sem abrir um editor bloqueante.
- Em erro ou ambiguidade que não possa ser resolvida com segurança, use `git rebase --abort` e preserve o backup.
- Compare antes/depois com `git range-diff` e, quando o conteúdo final deveria ser idêntico, com `git diff <backup> <resultado> --stat`.

### Redistribuir uma feature entre branches

1. Diagnostique e crie backup da composição original.
2. Defina explicitamente quais arquivos ou hunks pertencem a cada branch.
3. Leve o conteúdo para a branch de destino com `git restore --source=<origem> -- <arquivos>` ou aplicação seletiva de commits/hunks e faça um commit focado.
4. Remova da origem somente o que foi transferido, em commit novo ou `fixup!` quando a reescrita estiver autorizada.
5. Reempilhe branches dependentes com `rebase --onto`, usando os SHAs antigos registrados.
6. Prove que o topo recomposto equivale ao backup original quando essa for a intenção: o diff deve estar vazio.
7. Rode testes e checks relevantes em cada branch que será entregue.

### Merge e conflitos

Antes de mesclar, calcule a base e use `git merge-tree` quando suportado para antecipar conflitos sem tocar na árvore. Respeite a estratégia solicitada (`--no-ff`, fast-forward ou squash) e não invente uma política.

Ao resolver conflitos:

1. Liste os arquivos com `git diff --name-only --diff-filter=U`.
2. Leia o contexto e os três estágios com `git show :1:<arquivo>`, `:2:` e `:3:`. Em rebase, lembre que “ours” representa a base que recebe e “theirs” o commit reaplicado.
3. Preserve a intenção compatível dos dois lados; não escolha um lado apenas por conveniência. Se houver conflito real de regra de negócio, pare e pergunte.
4. Regenere lockfiles e artefatos derivados com a ferramenta do projeto em vez de mesclá-los manualmente quando isso for seguro e reproduzível.
5. Garanta que não restaram marcadores com `git grep -nE '^(<<<<<<<|=======|>>>>>>>)'`.
6. Faça staging dos arquivos resolvidos, continue a operação e execute testes/lint relevantes.

## Saída

Comece pelo resultado. Informe o estado final, validações executadas, referência de backup, stashes criados e qualquer ação ainda aguardando confirmação. Não despeje logs extensos quando um resumo verificável for suficiente.
