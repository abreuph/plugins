# Engineering Guidelines — Operational Baseline

## Purpose

This reference is CodeRune's compact engineering policy for analysis, implementation, review, and Forge task generation. It applies to frontend and backend work without assuming a language, framework, or architecture.

Use it as a **constraint source**, not as text to copy wholesale into plans or tasks. Select only the rules that materially affect the current change.

## Decision hierarchy

Apply guidance in this order:

1. user request and acceptance criteria;
2. repository rules and explicit project decisions;
3. existing contracts, tests, and observed behavior;
4. practices appropriate to the detected technology and versions;
5. the general principles in this reference.

Do not override a valid local rule with a generic best practice.

## Before changing code

Inspect project evidence and record only what influences the task:

- language, runtime, framework, libraries, architecture, and local conventions;
- manifests, lockfiles, configuration, documentation, structure, imports, and tests;
- official project commands for test, lint, static analysis, formatting, build, and run;
- affected area, public contracts, data, integrations, and compatibility risks.

Do not invent technologies or versions. If a version cannot be confirmed, state that it is unconfirmed.

## Required execution flow

Use this sequence proportionally to the task:

1. **Understand** — define objective, constraints, inputs, outputs, and acceptance criteria.
2. **Inspect** — read relevant rules, code, configuration, tests, and useful history.
3. **Identify** — determine stack, versions, architecture, conventions, and official commands.
4. **Plan** — choose the smallest coherent change and how to prove it works.
5. **Implement** — change only what is necessary while preserving contracts and existing work.
6. **Validate** — run checks proportional to risk and address failures found.
7. **Review** — inspect the final diff and report results, validations, risks, and limitations.

Principles and patterns are tools, not dogma. Correctness, clarity, simplicity, security, and consistency with the real system come first.

## General implementation rules

- Make the smallest coherent change that solves the requested problem.
- Do not edit unrelated files or discard existing work.
- Do not add dependencies or abstractions without a concrete need.
- Do not perform destructive actions without authorization.
- Validate data at trust boundaries and handle errors explicitly.
- Protect secrets and sensitive data.
- Preserve public compatibility unless the task explicitly authorizes a break.
- Consider concurrency and partial failure when they are relevant.
- Add or update tests proportionally to risk.
- Run only discovered/project-native checks and never invent results.
- Review the final diff before declaring completion.

## Frontend lens

Apply when frontend/UI behavior is in scope:

- keep components focused and interfaces clear;
- separate presentation, state, and integration when it improves clarity;
- treat loading, empty, success, error, timeout, and permission states explicitly when applicable;
- client-side validation guides the user but is not the final authority;
- preserve semantic markup, keyboard access, focus behavior, contrast, responsiveness, and associated messages;
- treat browser data as untrusted and protect tokens/secrets;
- measure performance concerns such as renders, bundle size, images, requests, and main-thread work when relevant;
- test behavior, interaction, accessibility, and integration without brittle implementation-detail tests;
- emit useful user-facing errors and experience telemetry only when the product requires it.

## Backend lens

Apply when backend/service behavior is in scope:

- keep domain rules clear and separate from transport/persistence when the architecture supports it;
- define consistent APIs with validation, errors, pagination/versioning, and compatibility as applicable;
- validate at boundaries and enforce authorization on the server and correct resource;
- use transactions for invariants and safe queries; justify indexes and keep migrations compatible;
- apply least privilege, protect secrets, and avoid exposing internal details;
- consider volume, concurrency, idempotency, timeout, bounded retry, and partial failure;
- test rules, contracts, critical persistence, integrations, and failure scenarios;
- produce appropriate structured logs, metrics, tracing, and health checks when operationally required.

## Security, data, and operation

- Never place credentials or secrets in code, examples, logs, or responses.
- Validate the format, size, and meaning of inputs.
- For migrations, consider data volume, locking, deployment compatibility, restart/resume behavior, and rollback.
- Bound work, concurrency, lists, retries, and resource usage.
- Caches need defined keys, validity/TTL semantics, and invalidation behavior.
- Logs, metrics, and errors must be useful without recording inappropriate sensitive data.

## Tests and validation

Choose validation according to risk and architecture: unit, integration, contract, interface, end-to-end, or non-functional tests as appropriate.

- Add a regression test for a reproducible defect when practical.
- Test observable behavior rather than irrelevant private details.
- Use doubles primarily at real boundaries or to control cost, instability, or failures.
- Run official project commands when available.
- If something cannot be validated, state why and record the remaining risk.

## Definition of done

A change is done only when applicable items are satisfied:

- requirements and acceptance criteria are met;
- the solution follows the detected language, framework, architecture, and local conventions;
- relevant security, data, compatibility, performance, and operational risks were addressed;
- applicable tests/checks passed, or limitations were recorded accurately;
- the diff is clean, scoped, and free of sensitive information;
- the final report makes clear what changed and how it was validated.

## Forge task generation policy

When creating `tasks.md`, derive task guidance from this reference **selectively**.

For each task:

1. identify the affected surface and risk;
2. attach only the engineering constraints that materially affect that task;
3. define observable verification evidence;
4. include compatibility, security, migration, accessibility, resilience, or operational work only when applicable;
5. avoid copying this reference into the task;
6. avoid repeating a constraint already captured once for the same task group unless repetition prevents ambiguity.

Prefer concise task metadata such as:

```markdown
- [ ] 2.1 Implement the authenticated endpoint.
  - Requirement: `identity/login`
  - Engineering: validate at the API boundary; enforce authorization server-side; preserve current error contract.
  - Verify: focused auth tests + project-native backend checks.
```

The goal is **policy inheritance without context duplication**.
