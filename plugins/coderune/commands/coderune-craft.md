---
name: coderune-craft
description: Roteia uma operação modular para a skill Feature Flow original sem iniciar Forge nem duplicar sua lógica.
---

Aplique a skill `coderune` no modo Craft. Este slash command chama-se `coderune-craft`; a skill orquestradora chama-se `coderune`.

Interprete os argumentos como `$coderune craft $ARGUMENTS`. Aceite `prd`, `bug`, `refactor-plan`, `techspec`, `tasks`, `execute` ou `review`, leia `references/craft.md` e delegue para a skill de destino original. Preserve integralmente as perguntas, aprovações, formatos, guardrails, hooks, registro e limites de autorização da skill delegada. Não converta o trabalho para Forge e não sincronize `docs/` com `openspec/` automaticamente.
