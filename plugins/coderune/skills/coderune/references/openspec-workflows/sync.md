# Forge Sync

Merge the selected change's delta specs into main specs without archiving the change. Read `artifact-format.md` before writing.

## Select and inspect

Use the shared change policy in `../openspec.md` and announce `Using change: <name>`. Locate delta specs only under `openspec/changes/<name>/specs/**/spec.md`. For every selected capability, read both the delta and its corresponding `openspec/specs/<capability-path>/spec.md` when it exists.

Require a current `review.md` verdict of `READY` or `READY WITH WARNINGS`. Recompute its application identity and change-artifact fingerprint; if either differs, stop and require `forge review` again. Main specs are intentionally outside this fingerprint because this workflow updates them and archive compares them separately. This prevents unimplemented or unreviewed deltas from becoming the main specification.

If there are no delta specs, report that nothing needs syncing and stop. If a capability path is ambiguous or escapes the planning root, stop.

## Intelligent merge

Apply operations idempotently:

- `ADDED`: add a missing requirement; if it already exists, reconcile it as modified;
- `MODIFIED`: replace the intended requirement body and merge scenarios without dropping surviving content;
- `REMOVED`: remove the named requirement block;
- `RENAMED`: rename the exact `FROM` requirement to `TO`.

Main specs use one `## Requirements` section and never retain delta operation headers. Preserve main-spec content not addressed by the delta and preserve an existing main `## Purpose`. For a new capability, seed Purpose from the delta or use a visible `TBD` placeholder.

Do not leave an empty Requirements section. Retiring a capability by deleting its final spec is allowed only when the change explicitly declares `retire_capabilities: true`, removal occurred in this sync, no unrelated content would be lost, and the resolved real file/directory remains inside the resolved real `openspec/specs/` root. Never follow a symlink or junction to delete an external target; otherwise stop that capability without writing it.

## Verify and report

Re-read every updated main spec and confirm all selected operations are reflected and unrelated scenarios remain. Run project/OpenSpec validation when it is already available; absence of the CLI is not a blocker.

Summarize capabilities and requirements added, modified, removed, renamed, or retired. State that the change remains active. `forge sync` never archives automatically.
