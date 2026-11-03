# Performance

Load this reference only for a concrete performance risk, target, or regression.

Use this sequence:

1. define metric, workload, environment, and threshold;
2. measure a reproducible baseline;
3. profile the relevant path;
4. change one justified bottleneck at a time;
5. repeat the same measurement and verify correctness.

Relevant measures may include p50/p95/p99 latency, throughput, CPU, memory, allocations, I/O, query count/time, bundle size, render time, or Core Web Vitals. Record the exact command/tool and environment when they materially affect comparison.

Do not promise percentage gains before measurement. If a representative environment is unavailable, record `PERFORMANCE: NOT RUN` and the residual risk.
