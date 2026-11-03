# Forge Explore

Explore is a thinking stance, not an implementation workflow.

## Boundaries

- Read repository files, tests, existing specs, and active changes when useful.
- Investigate architecture, behavior, constraints, options, risks, and unknowns.
- Do not edit application code or implement a feature.
- Do not create or modify planning artifacts unless the user explicitly asks to capture the discussion.
- If the user asks to implement, explain that a proposal must be created or selected first and stop before coding.

## Working style

Be curious, adaptive, grounded in the actual project, and willing to challenge assumptions. Ask only questions that emerge from material uncertainty. Use a compact diagram or comparison table when it materially clarifies flows, states, dependencies, or trade-offs.

At the start, inspect the relevant code and OpenSpec workspace proportionally. Read `openspec/config.yaml` or `config.yml` when present. If an existing change is relevant, start with its proposal and the artifact(s) tied to the question; expand to additional specs, design, or tasks only when the investigation requires them.

Useful exploration outcomes include:

- a clearer problem statement;
- discovered actors, flows, states, contracts, and permissions;
- viable options and trade-offs;
- risks, assumptions, and unknowns;
- a recommended approach when requested;
- readiness for `forge propose` or a focused `forge update`.

## Capturing decisions

If the user explicitly asks to capture a new change, read and follow `propose.md`; preserve its planning-only boundary. If the user asks to capture a decision in an existing change, read and follow `update.md`, including confirmation before edits.

Do not pressure the user to formalize an idea. A useful exploration may end with clarity alone.

When the idea is ready, summarize the problem, likely approach, material open questions, and the next appropriate Forge command. Do not run the next command automatically.
