# Forge Update

Revise an existing change's planning artifacts and keep them coherent. Never edit application code.

Read `artifact-format.md` before a substantial rewrite. When revising `tasks.md`, also read `../engineering-guidelines.md` once and keep task-level engineering constraints selective, concise, and proportional to risk.

## Select and inspect

Select the change using the shared policy in `references/openspec.md` and announce it. Read:

- `.openspec.yaml`;
- every existing proposal, delta spec, design, and task file;
- project context and artifact rules;
- relevant main specs when a delta modifies an existing capability.

If the user supplied a specific decision, use it as the starting edit. If they only requested coherence, identify contradictions, gaps, stale assumptions, and duplication across all existing artifacts.

## Propose before writing

For each affected artifact:

1. explain the proposed revision and why it is necessary;
2. show the meaningful behavioral or scope effect;
3. obtain user confirmation before writing that artifact;
4. leave rejected revisions unchanged.

Confirmation is required even when the user broadly said “update”; that request authorizes analysis and proposed revisions, while the per-artifact confirmation protects the plan from unintended scope changes.

## Reconcile in every direction

An edit to any artifact may require changes to earlier or later artifacts:

- changed intent or scope may update proposal, specs, design, and tasks;
- changed behavior must update the relevant delta spec and verification tasks;
- a design decision must remain compatible with requirements and scope;
- task changes must not silently weaken requirements;
- revised tasks must preserve or refresh applicable `Engineering` constraints and `Verify` evidence when scope or risk changes;
- renamed capability paths must remain consistent across every artifact.

Edit only artifacts that already exist. Do not create missing artifacts or new delta-spec files during update; report what is missing and recommend a new `forge propose` when the intent is actually a distinct change.

## Finish

After confirmed edits, re-read all artifacts and check coherence. Report revised and rejected files, unresolved gaps, and the next appropriate action:

- missing planning artifacts → complete them with a new planning request;
- implementation must catch up → `forge apply <change>`;
- everything is implemented → report that planning and implementation are aligned; no automatic next workflow is required.

Do not execute the next action automatically.
