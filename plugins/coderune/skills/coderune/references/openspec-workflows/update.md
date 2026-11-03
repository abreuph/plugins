# Forge Update

Revise an existing change's planning artifacts and keep them coherent. Never edit application code. OpenSpec remains the source of truth.

Read `artifact-format.md` and `../traceability.md` before a substantial rewrite. When revising `tasks.md`, also read `../engineering-guidelines.md` only as needed to keep task-level constraints and `Verify` selective, concise, and proportional to risk. Route product/spec changes to Sona, data changes to Swain, performance targets to Dr. Mundo, and UI decisions to Hwei.

## Default agent flow

Use Ryze by default. Add only the specialist directly related to the revision:

- Vel'Koz for unresolved technical discovery or blast radius;
- Braum for security/auth/trust-boundary changes;
- Malphite for infrastructure/migration/runtime changes;
- Lux for copy/terminology/DX/clarity/documentation changes.
- Hwei for product UI/UX, visual direction, interaction, responsive behavior, or accessibility changes.

Do not invoke Ornn or Sion merely to edit planning artifacts.

## Select and inspect

Select the change using the shared policy in `references/openspec.md` and announce it.

Start with the artifact(s) named by the user or clearly affected by the new decision. Also read the minimum linked artifacts needed to preserve coherence:

- proposal section when intent/scope changes;
- relevant delta spec when observable behavior changes;
- relevant design decision when implementation constraints change;
- related task section when implementation or verification work changes;
- relevant main spec when a delta modifies an existing capability.

Do not read every spec/design/task section by default. Expand only when a proposed revision may affect them or when traceability is unclear.

If the user only requested a general coherence review with no target, broaden inspection across the existing artifacts as necessary.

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
- refresh risk, `AC-NNN`, `TEST-ID`, and planned evidence mappings when the revised decision changes them;
- renamed capability paths must remain consistent across every affected artifact.

Edit only artifacts that already exist. Do not create missing artifacts or new delta-spec files during update; report what is missing and recommend a new `forge propose` when the intent is actually a distinct change.

## Finish

After confirmed edits, re-read the changed artifacts plus their linked dependencies and check coherence. Broaden to the full change only when necessary to rule out cross-artifact contradiction.

Report revised and rejected files, unresolved gaps, and the next appropriate action:

- missing planning artifacts → complete them with a new planning request;
- implementation must catch up → `forge apply <change>`;
- everything is implemented → report that planning and implementation are aligned; no automatic next workflow is required.

Do not execute the next action automatically.
