#!/usr/bin/env bash
# Read-only one-node audit. Review and redact output before sharing.
set -u
CASSANDRA_HOME="${CASSANDRA_HOME:-/opt/apache-cassandra-4.0.13}"
N="${CASSANDRA_HOME}/bin/nodetool"
echo '=== HOST ==='; hostname; hostname -I
cat /etc/redhat-release 2>/dev/null || true
uname -r; java -version 2>&1 || true
echo '=== CASSANDRA ==='
[ -x "${CASSANDRA_HOME}/bin/cassandra" ] && "${CASSANDRA_HOME}/bin/cassandra" -v 2>&1 || true
for c in version status describecluster info; do echo "=== nodetool $c ==="; "$N" "$c" 2>&1 || echo "[WARN] $c failed"; done
echo '=== RESOURCES ==='; lscpu 2>/dev/null | head -n 25; free -h; df -hT; lsblk 2>/dev/null || true
echo '=== SELECTED CONFIG: REDACT BEFORE SHARING ==='
CFG="${CASSANDRA_HOME}/conf/cassandra.yaml"
[ -r "$CFG" ] && grep -E '^(cluster_name|num_tokens|listen_address|rpc_address|endpoint_snitch|commitlog_directory|data_file_directories)' "$CFG" || true
R="${CASSANDRA_HOME}/conf/cassandra-rackdc.properties"
[ -r "$R" ] && sed -E 's/(dc|rack)=.*/\1=<REDACTED>/' "$R"
echo 'Audit complete. No configuration or data changed.'
