# Craft Routing

Craft is CodeRune's compatibility-preserving interface for modular Feature Flow operations. It is a router, not a second implementation of those skills.

## Commands

| Craft command | Required target skill | Primary specialist |
| --- | --- | --- |
| `craft prd` | `create-prd` | Sona |
| `craft bug` | `create-bug-report` | Vel'Koz |
| `craft refactor-plan` | `create-refactor-plan` | Vel'Koz; Ornn only for concrete implementation feasibility |
| `craft techspec` | `create-techspec` | Azir plus a domain specialist only when needed |
| `craft tasks` | `create-tasks` | Ryze routes context; the target skill owns task approval and generation |
| `craft execute` | `execute-task` | Ornn and Sion as required by the target skill |
| `craft review` | `review-feature` | Sion and Viktor as required by the target skill |

## Dispatch contract

1. Preserve the user's arguments and identify exactly one target skill.
2. Load and follow that skill's current `SKILL.md` as the procedural authority.
3. Let the target skill resolve required inputs, paths, registry state, approvals, hooks, execution mode, commits, and evidence.
4. Do not duplicate its templates or infer that a short alias supplies missing required inputs.
5. If the target skill is unavailable, stop and name it. Do not synthesize a look-alike workflow.

Direct invocations such as `$create-prd` and `$execute-task` remain first-class and must behave exactly as before. Craft adds an optional CodeRune entry point only.

## Artifact boundary

- Craft target skills own `docs/features/`, `docs/bugs/`, `docs/refactors/`, and `docs/registry.json` according to their own contracts.
- Forge owns `openspec/` and remains unchanged.
- Never mirror, merge, convert, or synchronize Craft and Forge artifacts unless the user explicitly requests a separate conversion task.
- Never continue from planning into implementation merely because the user entered through Craft; the target skill's phase and authorization boundaries still apply.

## Argument guidance

- `prd`, `bug`, and `refactor-plan` may start from a name or natural-language description; the target skill still gathers every required input.
- `techspec`, `tasks`, and `review` should receive the item folder when ambiguity is possible.
- `execute` accepts the forms supported by `execute-task`: a single task number, or `all` with `--sequential`, `--sequential-inline`, or `--parallel`; the path may be omitted only when the target skill can resolve it from the registry.
