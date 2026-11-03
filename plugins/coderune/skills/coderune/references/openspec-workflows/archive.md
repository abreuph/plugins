# Forge Archive

Archive a completed Forge change. Archive is a strict lifecycle gate, not a way to hide unfinished work.

## Preconditions

Select the change using `../openspec.md`, announce it, and verify all of the following:

1. every required planning artifact exists and every task is checked;
2. `review.md` records `READY` or `READY WITH WARNINGS` for the current implementation and planning state;
3. all delta specs are already reflected in main specs (`forge sync` complete);
4. no unresolved critical/high finding or material `SPEC-DEVIATION` remains;
5. required evidence is present, with any `NOT RUN` limitation explicitly accepted by the review verdict.

If any precondition fails, stop and name the exact next command. Do not bypass the gate by confirmation.

Recompute the application identity and change-artifact fingerprint recorded in `review.md`. If either differs, treat the verdict as stale and require `forge review` again. Exclude `review.md` and main specs from that fingerprint; validate main specs separately against every delta before moving the change.

## Archive operation

Resolve the real planning root and ensure both source and target remain inside its `openspec/changes/` directory. Use target:

```text
openspec/changes/archive/YYYY-MM-DD-<change-name>/
```

If the change already starts with `YYYY-MM-DD-`, do not add a second date. If the target exists, stop without overwriting. Move the complete change directory, including `.openspec.yaml`, artifacts, and evidence.

## Report

Report source change, archive path, review verdict, sync state, and completion state. Archive does not edit application code or main specs.
