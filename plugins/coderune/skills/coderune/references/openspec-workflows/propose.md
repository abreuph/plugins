# Forge Propose

Create a complete default `spec-driven` change plan in one pass. This workflow edits planning artifacts only and must stop before implementation.

Read `artifact-format.md` before writing. Read `../engineering-guidelines.md` once as the engineering baseline for task generation; do not duplicate it into the artifacts.

## Input and ambiguity

Accept a kebab-case change name or a natural-language description. Derive a short kebab-case name from a description.

Do not proceed without understanding the intended change. Ask before writing when ambiguity materially changes scope, observable behavior, compatibility, security, data, external contracts, or acceptance criteria. Make reasonable minor assumptions and record them in the artifacts.

If `openspec/changes/<name>` already exists, do not overwrite it. Ask whether to update that change or use a distinct name.

## Discover before planning

Inspect enough of the project to ground the plan:

- repository instructions and current Git state;
- relevant code, tests, public contracts, data models, and documentation;
- existing main specs and active changes;
- `openspec/config.yaml` or `config.yml`, including context and artifact rules;
- established capability paths and artifact style;
- the engineering areas and risks that actually apply to this change (frontend, backend, security, data, compatibility, performance, operations, migration, resilience).
- for visual work, the existing design system, affected user journey, applicable content states, target viewports/platforms, and accessibility constraints from `../ui-ux.md`.

Use evidence from the repository. Do not invent components, commands, or requirements. Read `../traceability.md`; use Sona and `../product-spec.md` when product intent or acceptance is material, Swain/`../database.md` for data work, and Dr. Mundo/`../performance.md` for explicit non-functional targets.

## Create the change

For the default schema, create:

```text
openspec/changes/<change-name>/
├── .openspec.yaml
├── proposal.md
├── design.md                 when materially useful
├── tasks.md
└── specs/<capability-path>/spec.md
```

Create missing `openspec/changes/` and `openspec/specs/` directories as needed. Do not replace an existing `openspec/config.yaml`.

Write artifacts in dependency order:

1. `.openspec.yaml` with `schema: spec-driven` and the current date.
2. `proposal.md` defining why, scope, capabilities, and impact.
3. One delta spec for every new or modified capability.
4. `design.md` when technical decisions or risks justify it; visual work with meaningful hierarchy, interaction, state, responsive, or accessibility decisions also justifies a proportional `UI/UX Contract` from `../ui-ux.md`. Otherwise report the deliberate skip.
5. `tasks.md` decomposing the complete plan into dependency-ordered, verifiable work. For each task, map Requirement → `AC-NNN` → Task → `TEST-ID` → planned Evidence and selectively inherit relevant engineering constraints. Evidence starts as `NOT RUN`; do not invent results or paste generic guidance.

Keep a concise working summary of completed dependencies. Before writing the next artifact, re-read only the linked sections needed for exact traceability or coherence; expand to the full dependency artifact when necessary. Apply configuration context and the matching `rules.<artifact-id>` as constraints without copying those instructions into output.

## Completeness checks

Before finishing, verify directly from disk:

- every named file exists;
- every capability in the proposal has a corresponding delta spec when behavior changes;
- each delta spec uses valid operation sections and concrete scenarios;
- design decisions are consistent with the specs;
- UI work defines applicable states, responsive/platform behavior, accessibility constraints, and rendered acceptance evidence proportionally;
- tasks cover implementation, relevant tests, contracts, migrations, documentation, and validation;
- task-level engineering constraints are relevant, concise, grounded in project evidence, and proportional to risk;
- `.openspec.yaml` contains the highest applicable risk tier;
- acceptance criteria and TEST-IDs form a complete, minimal traceability chain;
- no task is checked;
- no application code was edited.

If the optional OpenSpec CLI is already installed, a non-mutating final validation may be run. CLI absence is not a failure.

## Output and stopping condition

Report:

- change name and absolute location;
- artifacts created and any deliberately skipped design;
- important assumptions or open questions;
- readiness for implementation.

End with: `The planning artifacts are ready for review. Use $coderune forge apply <change-name> in a new request when you want to implement them.`

Stop. Never continue into `apply` in the same request, even when the original user message asked to build the feature.
