# Incident — Disk Pressure

Identify filesystem with `df -hT`; inspect mounts using `lsblk`; identify large directories with approved read-only `du` commands; review data, commitlog, saved caches, logs, snapshots, backup staging, compaction backlog and headroom. Notify application/infrastructure owners.

Never manually delete SSTables, commitlogs, hints or Cassandra data files. Do not remove snapshots until retention, backup verification and correct procedure are confirmed. Escalate before changing storage/compaction settings.
