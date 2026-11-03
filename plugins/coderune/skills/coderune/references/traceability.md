# Risk, Traceability, and Evidence

## Risk tier

Classify each Forge change once and revise it when scope changes:

- `low`: local, reversible, no sensitive boundary or contract change;
- `medium`: multiple modules, public behavior, UI flow, or moderate migration/operational impact;
- `high`: auth, money, sensitive data, destructive migration, broad compatibility, or difficult rollback;
- `critical`: safety-critical, irreversible high-impact operation, or credible severe security/data-loss exposure.

Use the highest applicable tier. The tier controls validation depth, not product priority.

## Traceability chain

Maintain the smallest complete chain:

```text
Requirement → AC-NNN → Task N.N → TEST-ID → Evidence
```

Keep AC IDs in the `tasks.md` acceptance registry and point to exact requirement/scenario names; never rename an existing scenario just to insert an ID. Pure `REMOVED` and `RENAMED` delta markers use an operation AC plus verification task, because the marker itself has no scenario.

Use an existing project test ID when one exists. Otherwise assign a stable local `TEST-<AREA>-NNN` identifier in `tasks.md`; it identifies the verification obligation and need not rename a test file.

## Evidence policy

Record compact results next to the task whenever practical:

```text
Evidence: TEST-AUTH-001 PASS — `npm test -- auth`; 12 passed.
```

Allowed statuses: `PASS`, `FAIL`, `NOT RUN`, `BLOCKED`. Include the real command, artifact, or observation and a short result. Link to logs/screenshots/reports instead of pasting raw output.

Create `evidence.md` only when medium/high/critical work has enough evidence that inline task notes become noisy. Never duplicate the same evidence in both places.
