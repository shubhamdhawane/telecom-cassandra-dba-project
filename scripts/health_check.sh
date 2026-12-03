#!/usr/bin/env bash
# Low-impact health snapshot; configure approved JMX authentication if required.
set -u
N="${CASSANDRA_HOME:-/opt/apache-cassandra-4.0.13}/bin/nodetool"
for c in status info tpstats compactionstats gcstats; do echo "=== nodetool $c ==="; "$N" "$c" 2>&1 || echo "[WARN] $c failed"; done
df -hT; free -h
