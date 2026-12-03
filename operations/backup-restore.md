# Backup and Restore Runbook

A Cassandra snapshot uses hard links on the same filesystem; it is not an off-host backup by itself. Copy snapshot contents to independent storage using an approved process. Coordinate schema, scope and timestamp. Backup components: schema/CQL, snapshots, incremental backups if enabled, commitlog archive for PITR if configured, topology/config templates and encrypted off-host copies.

## Pre-backup
1. Confirm keyspace/table scope and retention.
2. Check cluster health and disk headroom on every node.
3. Confirm snapshot tag, off-host destination, encryption and access.
4. Capture schema and exact Cassandra version.
5. Obtain approval and notify application owners.

## Restore
1. Provision isolated compatible cluster; apply matching schema.
2. Transfer files securely and verify checksums.
3. Follow exact-release SSTable restore procedure.
4. Validate ownership, permissions and service health.
5. Validate sample rows, counts, TTL and application queries.
6. Record recovery duration, gaps, errors and sign-off.

Never test restore on shared live cluster. Never manually delete SSTables or commitlogs. An untested backup is not proven.
