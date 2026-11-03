# Forge Review

Perform an independent, spec-aware completion review. This workflow is read-only for application code and planning artifacts; its only allowed write is the dedicated `review.md` verdict record.

## Select the change

Use the shared active-change policy in `../openspec.md`, announce `Using change: <name>`, and read `../traceability.md`.

## Inputs

Load only:

1. the change risk tier, every task in `tasks.md`, and any linked `evidence.md`;
2. every delta requirement/scenario plus the `AC-NNN` registry from `tasks.md`, comparing each AC with its exact scenario or removal/rename operation marker, including anything not referenced by an implementation task;
3. relevant design decisions and UI/UX Contract;
4. implementation diff and affected public/data contracts;
5. Sion and specialist results actually produced.

If traceability is missing, expand only enough to identify the gap. Do not repair artifacts during review.

## Review flow

1. Ryze assembles the bounded review packet.
2. Sion confirms the recorded checks and distinguishes `PASS`, `FAIL`, `NOT RUN`, and `BLOCKED`.
3. Viktor independently compares Requirement → AC → Task → TEST-ID → Evidence with the implementation.
4. For UI, data, security, performance, or operations risk, include the applicable specialist verdict without repeating their work.

Check completeness first: pending tasks, behavioral requirements/scenarios without task-linked ACs, removal/rename operations without operation ACs, ACs without TEST-IDs, and required TEST-IDs without evidence prevent both `READY` and `READY WITH WARNINGS`. Then check correctness, scope, contracts, data integrity, permissions, failure states, compatibility, and proportional validation. Mark any material mismatch as `SPEC-DEVIATION`.

## Verdict

Viktor returns exactly one:

- `READY`: no material finding and required evidence is present;
- `READY WITH WARNINGS`: only optional, low-impact limitations remain and their acceptance is explicit;
- `CHANGES REQUIRED`: a defect, missing required evidence, or material spec deviation must be resolved;
- `BLOCKED`: review cannot be completed because a required input/environment is unavailable.

Critical/high findings, material `SPEC-DEVIATION`, incomplete tasks, and missing required traceability/evidence prevent both ready verdicts. Report findings first, then traceability coverage, evidence limitations, residual risk, and next action. Do not edit code or planning artifacts.

## Persist the verdict

Write `openspec/changes/<change>/review.md` with the verdict, local review date, risk tier, inspected application revision/bounded diff identity, a fingerprint of the reviewed change artifacts, findings, traceability/evidence summary, limitations, and residual risk. The fingerprint covers `.openspec.yaml`, proposal, design, tasks, delta specs, and evidence, but excludes `review.md` and main specs. Replace only this report on a later review. If the application identity or fingerprinted artifacts change, the verdict becomes stale and review must run again.
