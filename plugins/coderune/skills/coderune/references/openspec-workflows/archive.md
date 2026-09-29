# Forge Archive

Finalize an active change and move it into the OpenSpec archive. Archiving is a recoverable directory move, but it must never conceal incomplete work or unsynced specifications.

## Select and inspect

Select the change using the shared policy and announce it. Resolve the exact active change directory and verify that it is inside `openspec/changes/` and outside `openspec/changes/archive/`.

Read its metadata and every existing planning artifact. Read `operations.archive.guidance` from project configuration when present.

## Completion warnings

Check:

- expected default artifacts: metadata, proposal, at least one delta spec when behavior changes, tasks, and design when the plan says it is required;
- unchecked `- [ ]` tasks;
- contradictions or known implementation/spec deviations.

Warnings do not permanently block archive, but list them clearly and obtain confirmation before continuing with incomplete artifacts or tasks.

## Assess spec synchronization

If delta specs exist, compare each with its corresponding main spec using the rules in `sync.md`. Show a combined summary of changes still needing synchronization.

Ask the user to choose:

- sync now, recommended when differences remain;
- archive without syncing;
- cancel.

If already synchronized, offer archive now, sync again, or cancel. Anything ambiguous must be clarified rather than treated as approval.

When sync is selected, run the internal `sync.md` workflow synchronously and verify every delta against the resulting main specs. If any mismatch or failure remains, stop without moving the change.

## Move safely

Create `openspec/changes/archive/` when missing.

Use the target name unchanged when the change name already starts with `YYYY-MM-DD-`; otherwise prefix the user's local current date:

```text
YYYY-MM-DD-<change-name>
```

Resolve and verify the exact source and target paths. If the target already exists, stop and report the collision. Do not overwrite, merge, or delete either directory.

Move the complete change directory, including `.openspec.yaml`, into the archive. Do not copy and then delete manually when an atomic filesystem move is available.

## Report

Report the original change name, schema, absolute archive location, sync outcome, and any incomplete-work warnings accepted by the user. Do not claim completion checks passed unless they were actually performed.
