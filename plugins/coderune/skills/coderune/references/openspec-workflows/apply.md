# Forge Apply

Implement or continue an active Forge change. This workflow may edit application code and task checkboxes, but it must remain within the selected change. OpenSpec is the source of truth.

## Default agent flow

Use **Ryze → Ornn → Sion** by default.

Add specialists only for a concrete risk:

- Vel'Koz when the task's behavior, blast radius, or root cause is still materially unclear;
- Braum for security/auth/trust-boundary risk;
- Malphite for build, CI/CD, containers, dependencies, migrations, deploy, or runtime risk;
- Lux for copy, terminology, DX, naming, clarity, or documentation that materially affects the task.
- Hwei for product UI/UX, visual direction, interaction, responsive behavior, accessibility, and rendered review.
- Swain for schemas, integrity, transactions, queries, indexes, migrations, or data lifecycle.
- Dr. Mundo for an explicit performance target, regression, or profiling-backed bottleneck.
- Sona only when implementation exposes a product/spec ambiguity; pause for `forge update` rather than deciding inside apply.

Do not invoke specialists only for another opinion.

## Select and establish readiness

Select the change using the shared policy in `references/openspec.md` and announce it.

Start with the smallest authoritative set:

1. `.openspec.yaml`;
2. `tasks.md`;
3. project/repository instructions relevant to implementation;
4. current Git state when needed to protect user work.

Identify the next pending task in dependency order. Then load only the OpenSpec context linked to that task:

- the referenced delta requirement(s) and relevant scenarios;
- the relevant section of `proposal.md` only when scope/intent is needed to interpret the task;
- only the `design.md` decision(s) that affect the task;
- task-local `Engineering` and `Verify` metadata.
- linked `AC-NNN`, `TEST-ID`, and current evidence status.
- applicable UI/UX constraints from task-local `Engineering`/`Verify` or the `UI/UX Contract` in `design.md`, when visual behavior is affected.

If traceability is incomplete or a decision cannot be made safely, expand to the minimum additional planning artifact required. Do **not** read every delta spec or the full design by default.

Use `../engineering-guidelines.md` only when task-local engineering constraints are insufficient or a new risk is discovered.

If required planning artifacts or the active task's necessary requirement are missing, report the exact gap and stop. Do not invent implementation requirements during apply.

Count checked and unchecked tasks and show current progress. If everything is already checked, validate proportionally against the relevant requirements and report that no implementation work remains; do not reimplement.

## Build the Context Pack

Ryze creates a compact task-local Context Pack containing:

```text
Change / Task
Risk tier
Linked requirement(s) and scenarios
Acceptance criteria (AC-NNN)
Applicable Engineering constraints
Relevant files / contracts
Relevant design decision(s) only
Applicable UI/UX constraints
Verify
TEST-ID(s) / evidence destination
Known risks / blockers
```

The Context Pack is a filtered view, not a replacement for OpenSpec. If it conflicts with an original artifact, the original artifact wins.

## Implement tasks

Process pending tasks in documented dependency order until all are complete or a real blocker occurs.

For each task:

1. Ryze identifies the task-local authoritative context and creates/refreshes the Context Pack;
2. Ornn inspects the affected current code and tests;
3. Ornn makes the smallest complete change satisfying the task, linked requirements/scenarios, and applicable constraints;
4. if implementation reveals a planning contradiction, missing decision, unsafe requirement, or necessary scope expansion, stop and recommend `forge update <change>`;
5. for UI work, Hwei inspects the rendered result at the specified viewports/states when tools permit, returns concrete findings to Ornn, and records `UI NOT VERIFIED` when rendering is unavailable;
6. Sion validates the implementation against the same requirements/scenarios, acceptance criteria, TEST-IDs, and `Verify`, including applicable UI states and accessibility criteria, expanding context only when evidence requires it;
7. record compact evidence as `PASS`, `FAIL`, `NOT RUN`, or `BLOCKED` in the task or its single linked `evidence.md`;
8. mark `- [ ]` as `- [x]` only after the specified behavior is fully implemented and the required verification is actually satisfied;
9. continue to the next unblocked task.

Preserve unrelated user changes. Follow project-native tools rather than assuming commands.

## Pause conditions

Pause and explain when:

- a task or requirement is materially ambiguous;
- planning artifacts contradict each other;
- implementation reveals a design, scope, contract, migration, data, or security problem;
- satisfying a task requires work beyond the authorized change;
- a validation error or external dependency blocks progress;
- the user interrupts.

Never silently narrow, defer, or simplify specified behavior to make a checkbox pass. Never silently implement behavior different from OpenSpec. Recommend `forge update <change>` when the plan needs revision.

## Completion validation

After implementation completes or pauses:

- compare each implemented task with its linked requirements/scenarios, applicable design decisions, and `Verify`;
- expand to proposal or additional specs only when needed to verify scope/coherence;
- run the project's relevant formatter, lint, type, test, build, migration, contract, accessibility, security, or resilience checks proportionally;
- for visual work, report Hwei's rendered-review verdict, target viewports/states exercised, artifacts observed, and anything not visually verified;
- evaluate completion against the applicable Definition of Done in `engineering-guidelines.md` without loading unrelated guidance;
- record only checks actually run and their real outcomes;
- mark meaningful mismatch as `SPEC-DEVIATION`;
- count overall task progress again.

Report tasks completed this session, requirements validated, files materially changed, validation outcomes, remaining work, and blockers. If every task is complete, recommend `forge review <change>`; do not issue Viktor's independent verdict inside apply.
