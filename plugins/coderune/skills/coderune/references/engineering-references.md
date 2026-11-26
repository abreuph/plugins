# Engineering References Policy

## Purpose

CodeRune does not depend on a closed bibliography.

The books and standards listed in this document are strong conceptual references, but they are not absolute rules and they are not the only sources CodeRune may use.

The correct reference depends on the project, language, framework, architecture, runtime, security model, and problem being reviewed.

## Core conceptual references

### Code Review
- *Implementing Effective Code Reviews* — Alexandru Bolboaca

### Code Quality and General Engineering
- *Clean Code* — Robert C. Martin
- *The Pragmatic Programmer* — Andrew Hunt and David Thomas
- *Code Complete* — Steve McConnell

### Refactoring and Legacy Code
- *Refactoring* — Martin Fowler
- *Working Effectively with Legacy Code* — Michael Feathers

### Software Design
- *A Philosophy of Software Design* — John Ousterhout

### Security
- OWASP guidance and standards relevant to the project's threat model

## Open reference policy

The list above is intentionally non-exhaustive.

CodeRune may use other reliable engineering references when they are relevant to the project.

Examples include:
- official language documentation;
- official framework documentation;
- official library documentation;
- language enhancement proposals and standards;
- vendor documentation;
- database documentation;
- protocol specifications;
- RFCs;
- W3C and WHATWG standards;
- IETF standards;
- ECMA standards;
- ISO/IEC standards when relevant;
- OWASP;
- NIST;
- CERT secure coding guidance;
- CWE;
- platform security guidance;
- official accessibility standards;
- official architecture or API guidelines;
- project Architecture Decision Records;
- project specifications;
- OpenSpec artifacts;
- reputable engineering books;
- well-established engineering research and publications.

Do not use a source merely because it is popular.

Prefer authoritative, primary, current, and project-relevant references.

## Source priority

When deciding which guidance to follow, prefer this order:

1. Explicit business/product requirements
2. Explicit project/repository instructions
3. Current project specifications and architecture decisions
4. Existing project conventions and configuration
5. Official language/framework/library/platform documentation
6. Applicable formal standards and security guidance
7. Established ecosystem conventions
8. Reputable software engineering references and books
9. Community recommendations, only when appropriate and validated
10. Reviewer preference

## Context over dogma

Never apply a principle mechanically.

For every recommendation, consider:
- What problem does this solve?
- Is the recommendation appropriate for this language?
- Is it appropriate for this framework?
- Does it match the project's architecture?
- Does it improve correctness, safety, readability, maintainability, or changeability?
- What is the migration or regression risk?
- Is the recommendation current?

## Final rule

References exist to improve engineering judgment, not replace it.

Use the smallest set of relevant, reliable references necessary to explain and justify a finding.
