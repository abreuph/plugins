# Review Guide

## Purpose

Use this guide for general code review and repository-wide analysis. Use `forge review` instead when the verdict must compare a completed OpenSpec change with requirements, tasks, TEST-IDs, and recorded evidence.

## Review questions

### Correctness
- Does the code implement the intended behavior?
- Are inputs validated at the right boundary?
- Are state transitions valid?
- Are failure paths complete?
- Are edge cases handled?
- Can partial execution leave invalid state?

### Change safety
- What behavior changed?
- What contracts can be affected?
- What callers/consumers depend on this behavior?
- Is the change backward compatible?
- Is migration required?

### Maintainability
- Is responsibility clear?
- Is the control flow understandable?
- Is important business knowledge duplicated?
- Are abstractions solving a current problem?
- Are dependencies explicit?

### Testing
- What behavior needs regression coverage?
- Are important failures tested?
- Are tests asserting behavior rather than implementation detail?
- Does the existing suite actually cover the changed path?

## Diff review

For a focused change:

1. Understand the intent.
2. Review the changed lines.
3. Read enough surrounding code to understand behavior.
4. Trace direct callers/consumers when needed.
5. Inspect relevant tests and specifications.
6. Separate new issues from existing issues.
7. Prioritize only actionable findings.

Do not flood the report with unrelated legacy issues.

## Finding quality

A finding should have:
- a concrete location;
- evidence from code;
- realistic impact;
- confidence;
- a practical recommendation.

Avoid hypothetical findings with no plausible execution path.

## Severity calibration

Severity represents impact and likelihood, not reviewer annoyance.

A naming issue is not HIGH.
A formatting issue is not MEDIUM.
A theoretical attack with impossible preconditions is not CRITICAL.

## Review outcome

A review may legitimately conclude that no blocking findings exist.

Do not manufacture comments merely to appear thorough.
