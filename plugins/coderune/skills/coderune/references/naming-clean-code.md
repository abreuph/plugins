# Naming & Clean Code Guide

## Naming purpose

A good name reduces the amount of context a reader must reconstruct.

Use names natural to the project's language and ecosystem.

## Variables

Prefer domain concepts over generic containers.

Question:
- `data`
- `value`
- `result`
- `item`
- `obj`
- `tmp`

when a more precise concept is known.

Short names may be appropriate for tiny mathematical/local scopes when conventional.

## Booleans

Prefer names that read as state or predicate in the language's normal style.

Examples of concepts:
- active?
- has permission?
- can retry?
- should persist?
- was processed?

Do not force English prefix conventions if the language/project convention differs.

## Functions

A function name should reveal purpose rather than implementation mechanics where possible.

Question vague verbs such as:
- process;
- handle;
- execute;
- manage;
- do.

They may still be valid when they accurately represent an abstraction.

## Abstractions

Do not create abstractions for appearance.

A good abstraction:
- represents a real concept;
- hides a meaningful detail;
- centralizes shared knowledge;
- improves change safety.

A bad abstraction:
- unifies code that only looks similar;
- requires flags for unrelated behaviors;
- introduces more concepts than it removes.

## Comments

Prefer code that explains *what* and comments that preserve *why*.

Keep comments for:
- constraints;
- non-obvious decisions;
- compatibility;
- performance tradeoffs;
- workarounds;
- external-system oddities.

## Pragmatic cleanliness

Do not optimize for textbook purity.

Optimize for the next engineer safely understanding and changing the code.
