# Data and Database

Load this reference only when persistence or data lifecycle is affected.

Inspect the existing schema, migrations, query layer, and project conventions before proposing changes. Record:

- entities, ownership, cardinality, nullability, defaults, and invariants;
- transaction boundaries, concurrency behavior, and idempotency;
- query paths and indexes justified by an actual access pattern;
- migration order, backfill, compatibility window, rollback, and validation;
- retention, deletion, privacy, audit, and recovery obligations when applicable.

Prefer database constraints for true data invariants and application validation for contextual rules. Never assume an index is useful without query evidence. A destructive or irreversible migration requires explicit risk, backup/recovery, and rollback treatment.
