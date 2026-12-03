# Day 1 — Existing Cluster Environment Audit

**Read-only only.** Audit all three nodes; do not restart, repair, drain, decommission, edit config, truncate or delete anything.

Run `scripts/day01_read_only_audit.sh` on each node, or:
```bash
hostname; hostname -I
cat /etc/redhat-release; uname -r; java -version
/opt/apache-cassandra-4.0.13/bin/nodetool version
nodetool status
nodetool describecluster
nodetool info
lscpu; free -h; df -hT; lsblk
grep -E '^(cluster_name|num_tokens|listen_address|rpc_address|endpoint_snitch|commitlog_directory)' /opt/apache-cassandra-4.0.13/conf/cassandra.yaml
cat /opt/apache-cassandra-4.0.13/conf/cassandra-rackdc.properties
```
Use full nodetool path if needed. If JMX auth is enabled, use approved local method; never put credentials in GitHub.

Record date/time, sanitized node alias, OS/kernel, Java/Cassandra versions, node status, DC/rack/snitch, token count, CPU/RAM, filesystem capacity/free space, data/commitlog paths, monitoring and warnings. `UN` means Up/Normal; `DN` means Down/Normal. Check every node and filesystem. Commit only sanitized summary, never raw logs/secrets/internal addresses.
