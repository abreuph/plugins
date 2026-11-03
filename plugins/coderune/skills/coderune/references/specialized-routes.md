# Forge Specialized Routes

These commands are intent shortcuts. They select the smallest relevant agent flow, but do not weaken OpenSpec authority, phase boundaries, validation, or authorization.

| Command | Primary flow | Intended use |
| --- | --- | --- |
| `forge fix` | Ryze → Vel'Koz → Ornn → Sion | Diagnose and repair a complex bug. |
| `forge secure` | Ryze → Braum → Ornn → Sion | Authentication, authorization, trust-boundary, or security change. |
| `forge migrate` | Ryze → Malphite → Ornn → Sion | Migration, dependency, release, deploy, or runtime transition. |
| `forge data` | Ryze → Swain → Ornn → Sion | Schema, query, transaction, integrity, or data-lifecycle change. |
| `forge optimize` | Ryze → Dr. Mundo → Ornn → Sion | Measured performance regression or target. |
| `forge design` | Ryze → Hwei → Ornn → Hwei → Sion | UI/UX implementation with preflight and rendered review. |
| `forge specify` | Ryze → Sona | Clarify product behavior and produce or update specification artifacts. |
| `forge clarify` | Ryze → Lux | Clarify terminology, documentation, API ergonomics, or developer experience. |

## Select the lifecycle phase

The shortcut expresses domain and intent; Ryze still selects the valid lifecycle action:

- if the user asks only to investigate or compare, use `explore` and do not implement;
- if a material new capability, contract, migration, security boundary, or unresolved product decision lacks an approved plan, use `propose` and stop;
- if an existing plan must change, use `update` and stop;
- if an approved active change exists, use `apply` with the shortcut's specialist flow;
- if the request explicitly authorizes a narrow, sufficiently understood repair and formal OpenSpec would not materially reduce risk, implement directly with the same specialist and validation boundaries;
- `specify` is planning-only unless the user separately requests implementation;
- `clarify` does not edit code or documentation unless the user requests edits.

After implementation, the ordinary `review → sync → archive` gates remain available and are never implied automatically. Add another specialist only for a distinct concrete risk. For example, a database migration may use both Swain and Malphite, while an authenticated UI flow may use Braum and Hwei.
