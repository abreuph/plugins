# Forge Apply

Implement or continue an active Forge change. This workflow may edit application code and task checkboxes, but it must remain within the selected change.

## Select and establish readiness

Read `../engineering-guidelines.md` once as the operational baseline for implementation and validation. Use task-local `Engineering` and `Verify` metadata as the primary compact context; expand back to the baseline only when a task is missing a necessary rule or new risk is discovered.

Select the change using the shared policy in `references/openspec.md` and announce it. Read directly from disk:

- `.openspec.yaml`;
- `proposal.md`;
- every delta spec under `specs/**/spec.md`;
- `design.md` when present;
- `tasks.md`;
- project context and applicable operation guidance;
- relevant repository instructions and current Git state.

If required planning artifacts or `tasks.md` are missing, report the exact missing files and stop. Do not invent implementation tasks during apply.

Count checked and unchecked tasks and show the current progress. If everything is already checked, verify proportionally and report that no implementation work remains; do not reimplement.

## Implement tasks

Process pending tasks in their documented dependency order until all are complete or a real blocker occurs.

For each task:

1. announce the task being worked on;
2. inspect the relevant current code and tests;
3. make the smallest complete change satisfying the task, its related requirements, and its applicable `Engineering` constraints;
4. run the task's `Verify` evidence and any additional focused validation justified by newly discovered risk;
5. mark `- [ ]` as `- [x]` only after the specified behavior is fully implemented and verified;
6. continue to the next unblocked task.

Preserve unrelated user changes. Follow project-native tools rather than assuming commands.

## Pause conditions

Pause and explain when:

- a task or requirement is materially ambiguous;
- planning artifacts contradict each other;
- implementation reveals a design, scope, contract, migration, or security problem;
- satisfying a task requires work beyond the authorized change;
- a validation error or external dependency blocks progress;
- the user interrupts.

Never silently narrow, defer, or simplify specified behavior to make a checkbox pass. Recommend `forge update <change>` when the plan needs revision.

## Completion review

After implementation completes or pauses:

- compare code with proposal, delta specs, design, and completed tasks;
- run the project's relevant formatter, lint, type, test, build, migration, contract, accessibility, security, or resilience checks proportionally;
- evaluate completion against the applicable Definition of Done in `engineering-guidelines.md`;
- record only checks actually run and their real outcomes;
- mark meaningful mismatch as `SPEC-DEVIATION`;
- count overall task progress again.

Report tasks completed this session, files materially changed, validation outcomes, remaining work, and blockers. If every task is complete, report the change as fully implemented and validated to the extent actually verified.
