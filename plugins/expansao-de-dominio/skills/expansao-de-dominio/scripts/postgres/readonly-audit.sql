\set ON_ERROR_STOP off
\pset pager off

\echo === IDENTIFICATION ===
SELECT current_database(), current_user, now(), version();

\echo === SETTINGS ===
SELECT name, setting, unit, source
FROM pg_settings
WHERE name IN (
  'shared_buffers',
  'effective_cache_size',
  'work_mem',
  'maintenance_work_mem',
  'max_connections',
  'checkpoint_segments',
  'checkpoint_timeout',
  'checkpoint_completion_target',
  'max_wal_size',
  'wal_buffers',
  'autovacuum',
  'autovacuum_max_workers',
  'autovacuum_naptime',
  'autovacuum_vacuum_threshold',
  'autovacuum_vacuum_scale_factor',
  'autovacuum_analyze_threshold',
  'autovacuum_analyze_scale_factor',
  'autovacuum_freeze_max_age',
  'random_page_cost',
  'effective_io_concurrency',
  'track_io_timing',
  'log_checkpoints',
  'log_min_duration_statement',
  'statement_timeout'
)
ORDER BY name;

\echo === DATABASE_SIZE ===
SELECT pg_size_pretty(pg_database_size(current_database())) AS database_size;

\echo === DATABASE_STATS ===
SELECT datname,
       numbackends,
       xact_commit,
       xact_rollback,
       blks_read,
       blks_hit,
       CASE WHEN blks_read + blks_hit > 0
            THEN round(100.0 * blks_hit / (blks_read + blks_hit), 2)
       END AS cache_hit_pct,
       temp_files,
       pg_size_pretty(temp_bytes) AS temp_bytes,
       deadlocks,
       stats_reset
FROM pg_stat_database
WHERE datname = current_database();

\echo === ACTIVITY ===
SELECT state, count(*)
FROM pg_stat_activity
WHERE datname = current_database()
GROUP BY state
ORDER BY count(*) DESC;

SELECT count(*) FILTER (
         WHERE xact_start IS NOT NULL
           AND now() - xact_start > interval '5 minutes'
       ) AS transactions_over_5m,
       count(*) FILTER (WHERE state = 'idle in transaction') AS idle_in_transaction,
       max(now() - xact_start) FILTER (WHERE xact_start IS NOT NULL) AS oldest_transaction,
       count(*) AS total_connections
FROM pg_stat_activity
WHERE datname = current_database();

\echo === LARGEST_TABLES ===
SELECT schemaname,
       relname,
       pg_size_pretty(pg_total_relation_size(relid)) AS total,
       pg_size_pretty(pg_relation_size(relid)) AS table_only,
       pg_size_pretty(
         pg_total_relation_size(relid) - pg_relation_size(relid)
       ) AS indexes_and_toast,
       n_live_tup,
       n_dead_tup
FROM pg_stat_user_tables
ORDER BY pg_total_relation_size(relid) DESC
LIMIT 25;

\echo === DEAD_TUPLES_AND_MAINTENANCE ===
SELECT schemaname,
       relname,
       n_live_tup,
       n_dead_tup,
       CASE WHEN n_live_tup + n_dead_tup > 0
            THEN round(100.0 * n_dead_tup / (n_live_tup + n_dead_tup), 2)
       END AS dead_pct,
       last_vacuum,
       last_autovacuum,
       vacuum_count,
       autovacuum_count,
       last_analyze,
       last_autoanalyze
FROM pg_stat_user_tables
WHERE n_dead_tup > 0
ORDER BY n_dead_tup DESC
LIMIT 30;

\echo === SEQUENTIAL_SCANS ===
SELECT schemaname,
       relname,
       seq_scan,
       seq_tup_read,
       idx_scan,
       n_live_tup
FROM pg_stat_user_tables
WHERE seq_scan > 0
ORDER BY seq_tup_read DESC
LIMIT 25;

\echo === LARGE_ZERO_SCAN_INDEXES ===
SELECT schemaname,
       relname,
       indexrelname,
       idx_scan,
       pg_size_pretty(pg_relation_size(indexrelid)) AS index_size
FROM pg_stat_user_indexes
WHERE idx_scan = 0
  AND pg_relation_size(indexrelid) > 1024 * 1024
ORDER BY pg_relation_size(indexrelid) DESC
LIMIT 30;

\echo === FREEZE_AGE ===
SELECT n.nspname,
       c.relname,
       age(c.relfrozenxid) AS xid_age
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE c.relkind = 'r'
  AND n.nspname NOT IN ('pg_catalog', 'information_schema')
ORDER BY age(c.relfrozenxid) DESC
LIMIT 25;

\echo === EXTENSIONS ===
SELECT extname, extversion
FROM pg_extension
ORDER BY extname;
