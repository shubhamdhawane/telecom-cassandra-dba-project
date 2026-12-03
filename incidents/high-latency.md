# Incident — High Read/Write Latency

1. Confirm operation, time window, consistency level and scope.
2. Determine whether all nodes or one node/DC is affected.
3. Correlate with deployment, traffic spike or query/schema change.
4. Inspect `nodetool tpstats`, `compactionstats`, `gcstats`.
5. Review CPU, heap/GC, disk I/O/capacity, network and logs.
6. Review query patterns, partition size, tombstones, hot partitions and retries.
7. Compare coordinator/replica metrics where available.

Do not immediately restart, blindly increase timeouts, run broad scans/tracing or launch repair/major compaction as a guess.

RCA fields: incident/severity, start/end, impact, detection, timeline, evidence, root cause, contributing factors, mitigation, permanent fix, prevention, owner/due date.
