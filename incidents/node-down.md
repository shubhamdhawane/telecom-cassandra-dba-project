# Incident — Node Down

Confirm status from multiple healthy nodes. Check host reachability, Cassandra process/service, system journal, Cassandra logs, disk and filesystem. Review recent OS/network/storage/config changes. Assess replica availability and application consistency impact. Preserve evidence.

Do not delete commitlogs, hints, data directories or system tables. Do not run removenode, assassinate, decommission, replace-address or restart without identifying failure mode and using an approved version-specific runbook.
