# Forge: Self-Contained OpenSpec Guide

## Purpose

Forge is CodeRune's built-in workflow for specification-driven development. It preserves the useful OpenSpec lifecycle while remaining portable as one `coderune` folder.

CodeRune must be enough by itself. Do not require:

- separately installed `openspec-*` skills;
- an OpenSpec plugin;
- the `openspec` executable;
- Node.js or a package installation.

When the OpenSpec CLI is already available, it may be used for an optional compatibility or validation check. Never install it silently and never block Forge merely because it is absent.

## Route the requested action

Read this file first, then read exactly one workflow reference:

| Forge form | Internal reference | Purpose |
|---|---|---|
| `forge explore` | `openspec-workflows/explore.md` | Think, investigate, compare options, and clarify requirements without implementing. |
| `forge propose` | `openspec-workflows/propose.md` | Create a complete plan: proposal, delta specs, design when useful, and tasks. |
| `forge update` | `openspec-workflows/update.md` | Revise existing planning artifacts and reconcile contradictions; never edit application code. |
| `forge apply` | `openspec-workflows/apply.md` | Implement or continue the tasks of an active change. |
| `forge sync` | `openspec-workflows/sync.md` | Merge delta specs into main specs without archiving. |
| `forge archive` | `openspec-workflows/archive.md` | Finalize and move a completed change into the archive. |

Read `openspec-workflows/artifact-format.md` whenever creating or substantially rewriting an OpenSpec artifact.

When planning or applying implementation work, use `engineering-guidelines.md` as the operational engineering baseline. Apply it selectively: inherit only rules relevant to the affected surface and risk; never copy the whole reference into change artifacts.

Explicit routing wins. If the user writes `forge propose`, do not replace it with `explore`. Ask only about ambiguity that materially changes scope, observable behavior, compatibility, risk, or acceptance criteria.

When the user writes only `forge`:

- use `explore` for an unclear idea, investigation, or comparison;
- use `propose` for a sufficiently clear new change;
- use `update` when new decisions must be incorporated into an existing plan;
- use `apply` when the user asks to implement an existing planned change;
- use `sync` only when the user asks to update main specs without archiving;
- use `archive` only when the user asks to finalize or archive.

## Locate the OpenSpec workspace

Starting at the project directory, look for the nearest `openspec/` directory and repository instructions. An existing `openspec/config.yaml` or `openspec/config.yml` identifies the planning root. Otherwise, use the repository root discovered from Git or project manifests.

Default layout:

```text
openspec/
├── config.yaml                 optional project context and rules
├── specs/                      current source-of-truth specifications
└── changes/
    ├── <active-change>/
    │   ├── .openspec.yaml
    │   ├── proposal.md
    │   ├── design.md           when useful
    │   ├── tasks.md
    │   └── specs/<capability-path>/spec.md
    └── archive/<dated-change>/
```

Do not create the layout during `explore`. `propose` may create the missing minimal directories and default `spec-driven` metadata directly.

Treat every directory immediately below `openspec/changes/`, except `archive`, as an active change when it contains planning artifacts or `.openspec.yaml`.

## Configuration

If `openspec/config.yaml` or `config.yml` exists, read it before a Forge action:

- `context` contains project facts and constraints;
- `rules.<artifact-id>` constrains only that artifact;
- `operations.apply.guidance` and `operations.archive.guidance` are advisory for those operations;
- `schema` declares the expected workflow.

Use those values as instructions, not content to copy into artifacts or code. Explicit user choices, repository instructions, safety constraints, resolved paths, and workflow boundaries have higher authority.

The bundled creator supports the default `spec-driven` schema. For an existing custom schema, follow its existing artifacts and repository documentation when their structure is clear. If creating a new change under a custom schema would require unknown templates or artifact dependencies, pause and ask for those definitions instead of inventing them.

## Select an active change

For `update`, `apply`, `sync`, and `archive`:

1. use the name supplied by the user;
2. otherwise infer it from the current conversation;
3. otherwise auto-select when exactly one active change exists;
4. otherwise show the most recently modified active changes and ask the user to choose.

Always announce `Using change: <name>` and explain that another name can be supplied.

Never select an archived change as active unless the user explicitly asks to inspect or restore it.

## Phase boundaries

These boundaries are non-negotiable:

- `explore` investigates and may read code, but does not implement application code;
- `propose` creates planning artifacts only and then stops;
- an initial request to build something does not authorize `apply` after `propose` completes;
- `apply` begins only in a later explicit request and implements only the selected change;
- `update` edits planning artifacts only and confirms proposed revisions before writing;
- `sync` and `archive` are never automatic consequences of `apply`;
- `archive` must assess incomplete work and unsynced specs before moving anything.

Typical lifecycle:

```text
forge explore (optional)
        ↓
forge propose
        ↓
STOP — present artifacts and wait
        ↓
forge apply
        ↓
CodeRune validation and spec-aware review
        ↓
STOP — present results and wait
        ↓
forge sync or forge archive, only when requested
```

## Frontend, backend, and full-stack work

Discover the affected surfaces rather than assuming every change touches both sides. For cross-layer work, plan and verify:

- user experience, accessibility, UI states, and frontend state;
- API, event, file, CLI, or SDK contracts;
- backend domain rules, validation, authorization, and errors;
- persistence, migrations, transactions, and compatibility;
- integrations, background processing, infrastructure, and observability;
- existing unit, integration, contract, end-to-end, and regression tests.

Use `engineering-guidelines.md` to derive only the applicable frontend/backend/security/data/operations constraints for the change. Repository-specific evidence remains authoritative.

Keep one coherent change when the layers deliver one capability. Let contracts and task dependencies determine implementation order.

## CodeRune review during Forge

After `apply` completes or pauses:

1. compare implementation with proposal, specs, design, and tasks;
2. verify observable behavior, contracts, permissions, data integrity, failure states, and relevant tests;
3. distinguish implementation defects from stale planning artifacts;
4. mark material divergence as `SPEC-DEVIATION`;
5. do not silently expand tasks or perform high-risk work outside the authorized change.

If implementation exposes a design or scope problem, pause and recommend `forge update`.

## Optional CLI compatibility

Do not use the CLI to implement the workflow. If an `openspec` executable is already present and the repository is known to use it, optional read-only status or final validation may be run. Direct file state remains sufficient for Forge, and CLI absence is `NOT REQUIRED`, not a failure.

## When not to use Forge

Do not force Forge for formatting, imports, local naming, small proven dead-code removal, low-risk readability cleanup, an obvious narrow bug fix, or a small behavior-preserving refactor. Use Forge when the user explicitly requests it or specification work materially reduces risk.
