# Security Review Guide

## Principle

Security review must follow the project's actual threat surface.

Do not dump a generic checklist as findings.

## Trust boundaries

Identify where untrusted data enters:
- network;
- browser/client;
- files;
- message queues;
- webhooks;
- CLI arguments;
- plugins;
- external APIs;
- database content reused as executable/markup data.

## Review areas

When relevant, inspect:

- authentication;
- authorization;
- object-level authorization;
- session/token lifecycle;
- secret handling;
- injection;
- command execution;
- path handling;
- file upload;
- request forgery;
- cross-site scripting;
- unsafe redirects;
- unsafe serialization/deserialization;
- cryptography;
- sensitive logging;
- rate limiting/abuse controls;
- dependency risk;
- insecure defaults;
- permission scope;
- tenant isolation;
- data exposure.

## Secret handling

If a secret appears in code:
- do not repeat the value;
- identify file/location;
- identify secret type;
- recommend rotation when exposure may have occurred;
- recommend secure storage appropriate to the project.

## Authorization

Never equate authentication with authorization.

Check:
- resource ownership;
- tenant boundaries;
- role/permission evaluation;
- indirect object access;
- administrative actions;
- server-side enforcement.

## Security severity

Use high severity only when there is a plausible exploit path and meaningful impact.

State assumptions when exploitability depends on deployment or configuration.

## Safe remediation

Prefer the smallest fix that closes the trust-boundary failure without creating compatibility breakage.
