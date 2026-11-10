# GetOverHere

Plugin para operações Git de ponta a ponta com o subagente Scorpion.

## Capacidades

- diagnóstico de estado, histórico, divergência e remotos;
- commits, amend, fixup, revert e cherry-pick;
- branches, tags, stash, worktrees e submódulos;
- rebase simples, autosquash e `rebase --onto`;
- redistribuição de arquivos ou mudanças entre branches dependentes;
- merge com antecipação e resolução contextual de conflitos;
- backups antes de reescrita e recuperação por reflog;
- confirmação antes de push, descarte destrutivo ou reescrita publicada.

## Uso

Use `$get-over-here`, `/get-over-here` ou peça diretamente a operação Git. Quando a plataforma oferece subagentes, a skill delega a execução ao Scorpion e aguarda o resultado.

## Segurança

O plugin preserva alterações não relacionadas, não força push em branches principais, não ignora hooks e usa apenas a identidade Git já configurada.
