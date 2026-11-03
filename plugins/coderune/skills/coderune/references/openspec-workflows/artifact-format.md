# Forge Artifact Format

Use these default `spec-driven` formats when CodeRune creates OpenSpec artifacts without an external CLI. Preserve a project's established language, headings, and capability organization when they already exist.

## Change metadata

Create `openspec/changes/<change-name>/.openspec.yaml`:

```yaml
schema: spec-driven
created: YYYY-MM-DD
risk: low
```

Use the user's local current date. Set `risk` to `low`, `medium`, `high`, or `critical` using `../traceability.md`. A project may add supported metadata such as `retire_capabilities: true`; never invent behavior-changing flags.

## `proposal.md`

```markdown
## Why

The problem, affected users or systems, and why the change matters now.

## What Changes

- Observable additions, modifications, or removals.
- Important boundaries and compatibility notes.

## Capabilities

### New Capabilities

- `<capability-path>`: concise responsibility.

### Modified Capabilities

- `<existing-capability-path>`: concise change.

## Impact

Affected modules, contracts, data, integrations, operations, and risks.
```

Use full capability paths relative to `specs/`, such as `identity/user-auth`. State `None` explicitly when a subsection has no entries. Keep implementation detail mainly in `design.md`.

## Delta spec

Location: `openspec/changes/<change>/specs/<capability-path>/spec.md`.

```markdown
## Purpose

Include for a newly introduced capability. This seeds the main spec when synced.

## ADDED Requirements

### Requirement: Descriptive name
The system SHALL provide the required observable behavior.

#### Scenario: Concrete case
- **WHEN** a precondition or action occurs
- **THEN** the observable result follows

## MODIFIED Requirements

### Requirement: Existing exact name
Write the complete intended requirement body and every scenario that should survive.

## REMOVED Requirements

### Requirement: Existing exact name

## RENAMED Requirements

- FROM: `### Requirement: Old Name`
- TO: `### Requirement: New Name`
```

Include only operation sections actually used. Requirements describe observable behavior, not implementation steps. Use SHALL/MUST for normative behavior and concrete scenarios for success, failure, boundary, permission, and compatibility cases that matter. Preserve exact existing scenario titles in `MODIFIED` requirements; stable AC IDs live in `tasks.md` and must not change scenario identity.

## `design.md`

Create it when the change has meaningful technical choices, multiple modules or layers, contracts, data changes, security implications, rollout concerns, or non-obvious trade-offs.

```markdown
## Context

Current system, constraints, affected surfaces, and relevant evidence.

## Goals / Non-Goals

**Goals:**
- ...

**Non-Goals:**
- ...

## Decisions

### 1. Decision title

Chosen approach, rationale, and rejected alternatives.

## Risks / Trade-offs

- [Risk] → Mitigation.

## Migration Plan

Incremental rollout and rollback when applicable.

## Open Questions

- Only unresolved questions that do not block the current plan.
```

## `tasks.md`

Tasks must be dependency-ordered, independently verifiable, and traceable to the proposal/spec/design. They must also inherit the **relevant** engineering constraints from `../engineering-guidelines.md` without reproducing that reference.

Prefer this compact form:

```markdown
## Acceptance Criteria

- `AC-001` — Requirement: `<capability/requirement>`; Scenario: `<exact title>`; Outcome: `<observable result>`.
- `AC-002` — Operation: `REMOVED <capability/requirement>`; Outcome: `<absence/compatibility result>`.

## 1. Area or phase

- [ ] 1.1 Concrete implementation action.
  - Requirement: `<capability/requirement>` when traceability is useful.
  - Acceptance: `AC-001`.
  - Engineering: only the applicable constraints for this task.
  - Verify: observable evidence and discovered project-native checks.
  - Tests: `TEST-AREA-001`.
  - Evidence: `NOT RUN` until a real check produces a result.

- [ ] 1.2 Next action after its prerequisites.
  - Engineering: omit when no extra constraint is needed.
  - Verify: focused verification evidence.
  - Tests: stable project test ID or local `TEST-AREA-NNN`.

## 2. Validation and documentation

- [ ] 2.1 Run the applicable discovered checks and record actual outcomes.
```

Task-generation rules:

- derive constraints from the affected surface and risk, not from a generic checklist;
- preserve repository rules, existing contracts, tests, and observed behavior before generic best practice;
- add frontend accessibility/state concerns only when UI behavior is affected;
- add backend boundary/auth/data/idempotency concerns only when relevant;
- add migration, rollback, compatibility, performance, resilience, and observability work only when justified;
- keep `Engineering` to the smallest useful statement; do not paste policy paragraphs;
- make `Verify` concrete enough that Sion can prove or challenge the task result.
- preserve the chain Requirement → AC → Task → TEST-ID → Evidence;
- preserve exact delta requirement/scenario identity; AC IDs are task-registry metadata, not title prefixes;
- for pure `REMOVED` or `RENAMED` markers, create an operation AC and verification task without adding scenarios to the marker;
- keep evidence inline unless medium/high/critical volume justifies one linked `evidence.md`;
- use only `PASS`, `FAIL`, `NOT RUN`, or `BLOCKED` and never paste raw logs.

Do not mark a task complete in planning. Avoid vague tasks such as “finish backend” or “test everything.” Include migrations, compatibility, security, documentation, and rollback work only when applicable.

## Main spec

Location: `openspec/specs/<capability-path>/spec.md`.

```markdown
# <Capability> Specification

## Purpose
What the capability does and why it exists.

## Requirements

### Requirement: Descriptive name
The system SHALL provide the required observable behavior.

#### Scenario: Concrete case
- **WHEN** a precondition or action occurs
- **THEN** the observable result follows
```

Main specs never contain `ADDED`, `MODIFIED`, `REMOVED`, or `RENAMED` operation headers.

## `review.md`

`forge review` may create this dedicated verdict record without changing planning intent:

```markdown
## Verdict

`READY | READY WITH WARNINGS | CHANGES REQUIRED | BLOCKED`

## Review Scope

- Date: YYYY-MM-DD
- Risk: low | medium | high | critical
- Application revision / bounded diff: <identity of the implementation reviewed>
- Change-artifact fingerprint: <identity/hash of .openspec.yaml, proposal, design, tasks, delta specs, and evidence>

## Findings

- Prioritized findings or `None`.

## Traceability and Evidence

- Coverage and material gaps.

## Limitations / Residual Risk

- Unverified items and consequences.
```

If the application revision/diff or fingerprinted change artifacts change afterward, the record is stale and cannot satisfy sync/archive gating. `review.md` itself and main-spec changes produced by `forge sync` are excluded; archive validates main specs separately against the deltas.

## Coherence rules

- Proposal defines intent and scope.
- Delta specs define required observable behavior.
- Design explains implementation decisions and constraints.
- Tasks implement and verify the previous artifacts.
- Every requirement should map to at least one implementation or verification task.
- Every acceptance criterion should map through a task and TEST-ID to actual evidence before completion review.
- Artifacts must not contradict each other.
- Project `context` and artifact-specific `rules` constrain writing but are never copied verbatim.
