# Prometheus and Grafana

Use existing monitoring if present. Verify exporter version, scrape targets and alert routing before modification.

Dashboard panels: node availability; read/write p50/p95/p99 latency; requests/timeouts/dropped messages; thread-pool active/pending/blocked; pending compactions; heap/GC pauses; disk growth; CPU, memory, I/O, network; exporter health.

Every alert needs severity, expression, evaluation window, owner, runbook, impact and escalation. Tune from measured baseline/SLO. Sanitize dashboard exports and remove private endpoints/tokens.
