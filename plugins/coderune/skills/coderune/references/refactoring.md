# Refactoring Guide

## Definition

Refactoring changes internal structure while preserving externally observable behavior.

Behavioral changes must be identified separately.

## Before refactoring

Establish:

- current behavior;
- desired structural improvement;
- contracts;
- relevant tests;
- risk boundaries;
- generated-code boundaries;
- repository instructions.

## Refactoring triggers

Common valid triggers include:

- duplicated business knowledge;
- excessive coupling;
- unclear responsibility;
- hard-to-test critical logic;
- deeply nested control flow;
- repeated unsafe patterns;
- high change amplification;
- inappropriate dependency direction;
- repeated defects caused by current structure.

## Weak triggers

Do not refactor solely because:

- another style is prettier;
- a design pattern could be used;
- the file is "too long";
- a class has many methods;
- a newer language feature exists;
- the reviewer would personally organize it differently.

## Incremental strategy

Prefer:
1. lock behavior with tests;
2. make one conceptual change;
3. run focused validation;
4. continue only when stable.

Avoid mixing:
- renaming;
- formatting;
- architecture changes;
- behavior changes;
- dependency upgrades

in a single huge change unless unavoidable.

## Extraction test

Before extracting a function/module/type, ask:

- Does the extracted thing have a meaningful domain or technical name?
- Does it own a coherent responsibility?
- Does extraction reduce cognitive load?
- Does it reduce duplication of knowledge?
- Does it make testing or change safer?

If not, extraction may only add indirection.

## Refactor escalation

Use a formal change specification when refactoring becomes a coordinated system change rather than a local implementation improvement.

Signals include:
- public contracts;
- schema/data migration;
- behavior changes;
- multiple capabilities/modules;
- architectural boundaries;
- rollout/rollback requirements;
- compatibility strategy.

When OpenSpec exists, follow `openspec.md`.
