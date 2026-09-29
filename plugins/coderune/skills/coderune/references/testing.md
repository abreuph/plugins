# Testing Review Guide

## Goal

Tests should give confidence about behavior and future change.

Coverage percentage alone is not the goal.

## Discover first

Identify:
- test runner;
- test categories;
- repository conventions;
- fixtures/factories;
- integration environment;
- CI test commands;
- flaky-test handling;
- coverage rules if any.

## Review important behavior

Prioritize:
- business rules;
- security boundaries;
- data integrity;
- public contracts;
- regressions;
- failure handling;
- concurrency when relevant;
- integration boundaries.

## Test quality

Prefer tests that:
- state behavior clearly;
- fail for a meaningful reason;
- avoid excessive implementation coupling;
- isolate only what needs isolation;
- use realistic boundaries;
- are deterministic.

Question tests that:
- mock everything;
- assert private implementation steps;
- duplicate framework behavior;
- sleep unnecessarily;
- depend on execution order;
- rely on global mutable state;
- pass without meaningful assertions.

## Bug workflow

For a confirmed bug:
1. reproduce it;
2. add a regression test when practical;
3. verify failure;
4. fix;
5. verify pass.

## Refactoring safety

Before structural change, identify the smallest test set that protects the behavior being preserved.

After focused tests pass, expand validation proportionally to blast radius.
