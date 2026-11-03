# Product and Specification

Load this reference only when product intent or acceptance needs clarification.

## Product contract

Capture only what affects observable behavior:

- actor and desired outcome;
- trigger, preconditions, and permission boundary;
- happy path plus meaningful empty, error, partial, and recovery states;
- business invariants and compatibility expectations;
- explicit non-goals;
- unresolved decisions that would change behavior.

## Acceptance criteria

Use stable identifiers within a change:

```markdown
## Acceptance Criteria

- `AC-001` — Requirement: `<capability/requirement>`; Scenario: `<exact scenario title>`; Outcome: `<observable result>`.
```

An AC must be testable, implementation-neutral, and linked to one requirement through its exact scenario title. Keep this compact registry in `tasks.md`; do not change canonical delta-spec headings to carry IDs. For `REMOVED` and `RENAMED`, use an operation AC describing the observable absence/new identity and compatibility result. Do not create ACs for internal steps unless the internal property is itself a required contract.

Sona owns the product formulation; Hwei may refine interaction states, and Sion defines how the observable result will be proven.
