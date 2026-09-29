# Forge Sync

Intelligently merge a change's delta specs into the main specs while leaving the change active.

Read `artifact-format.md` before writing.

## Select and locate specs

Select the change using the shared policy and announce it. Delta specs are only the files under:

```text
openspec/changes/<change>/specs/**/spec.md
```

Do not infer deltas from proposal, design, or tasks. Preserve each complete capability path relative to the change's `specs/` directory.

Main specs live at:

```text
openspec/specs/<capability-path>/spec.md
```

If the caller explicitly names a subset of existing delta files, sync only that subset. Reject a named path that is not an actual delta for the selected change.

If no delta specs exist, report that there is nothing to sync and stop without writing.

## Merge each capability

Read the delta and its current main spec before editing. Apply configuration rules for specs as constraints.

- **ADDED:** add a missing requirement; if the exact requirement already exists, reconcile it as a modification.
- **MODIFIED:** replace or merge the named requirement's description and mentioned scenarios while preserving valid scenarios and content the delta does not remove.
- **REMOVED:** remove the entire named requirement block.
- **RENAMED:** rename the exact `FROM` requirement to `TO` without duplicating it.
- **Purpose:** an existing main spec's Purpose remains authoritative. For a new capability, copy the delta Purpose; use a clearly marked brief `TBD` only if the delta omitted it.

For a new capability, create the main-spec format defined in `artifact-format.md`. Never copy delta operation headers into a main spec.

The merge must be idempotent: running it twice produces no additional changes.

## Capability retirement

Deleting the entire main `spec.md` is allowed only when all are true:

1. requirements removed by this sync leave no requirement blocks;
2. the spec was not empty before the sync;
3. the remaining file contains only the canonical title, Purpose, Requirements header, requirement content, scenarios, or fenced examples;
4. `.openspec.yaml` declares `retire_capabilities: true`;
5. the resolved spec path is inside the real `openspec/specs/` root and not reached through an external symlink.

Otherwise stop for that capability without leaving an empty `## Requirements` section. Explain the missing retirement condition.

## Validate and report

After merging, re-read every affected main spec and verify:

- no delta operation headers remain;
- added and renamed requirements exist exactly once;
- modified requirements preserve unaffected scenarios;
- removed requirements are absent;
- the document has Purpose and Requirements sections unless intentionally retired.

Use the OpenSpec CLI only as an optional extra validation when already available. Report capabilities updated; requirements added, modified, removed, or renamed; newly created specs; TBD purposes; and retired capabilities. The selected change remains active.
