# Architecture Review Guide

## Goal

Evaluate whether the current structure supports correctness, change, testing, and operational reliability.

Do not reward architecture for complexity.

## Examine

- module boundaries;
- domain boundaries;
- ownership;
- dependency direction;
- shared state;
- public contracts;
- infrastructure coupling;
- cyclic dependencies;
- cross-cutting concerns;
- integration boundaries;
- deployment/runtime boundaries when relevant.

## Questions

- Does each area own a coherent responsibility?
- Are dependencies flowing in understandable directions?
- Is business logic coupled to infrastructure unnecessarily?
- Are shared abstractions genuinely shared concepts?
- Does a central module know too much?
- Are boundaries enforced or merely represented by folders?
- Is state ownership obvious?
- Can important behavior be changed without touching unrelated areas?
- Are failures contained?

## Architecture smells

Potential signals:
- dependency cycles;
- "god" modules;
- generic shared modules that own unrelated concepts;
- domain rules duplicated across delivery layers;
- infrastructure types leaking everywhere;
- excessive service-to-service chat;
- broad mutable global state;
- hidden side effects;
- event chains with unclear ownership;
- synchronous coupling across unrelated concerns.

These are signals, not automatic defects.

## Pattern neutrality

Do not prescribe:
- microservices;
- monolith;
- DDD;
- clean architecture;
- hexagonal architecture;
- CQRS;
- event sourcing;
- MVC;
- layered architecture

without showing why the current system has a problem those patterns solve.

## Architecture finding

A useful architecture finding explains:
1. current coupling or boundary problem;
2. concrete consequence;
3. expected direction of improvement;
4. migration risk;
5. smallest useful step.
