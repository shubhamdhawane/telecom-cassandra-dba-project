# Telecom Real-Time Data Platform — Cassandra DBA Project

Hands-on DBA learning project for an **existing 3-node Apache Cassandra 4.0.13 cluster on RHEL 9**. Telecom records are synthetic; this is a learning lab, not a real carrier platform.

## Scope
Subscribers, CDRs, SMS, mobile-data usage, cell-tower events, recharges and network alerts. Focus: architecture, query-first data modeling, CQL, security, daily operations, repair, backup/restore, monitoring, incidents and upgrade/migration planning.

## Start here
1. Read `architecture/project-architecture.md`.
2. Complete `day-wise-activities/day-01-environment-audit.md`.
3. Run `scripts/day01_read_only_audit.sh` on each node.
4. Record only sanitized results. Verify current IPs, DC/rack, cluster name and versions; do not assume earlier values remain correct.

## Safety
Day 1 is read-only. Do not restart, drain, decommission, repair, truncate, delete files or edit configuration without approved change, impact assessment and rollback. Never manually delete Cassandra SSTables, commitlogs, hints or data directories. Never commit credentials, keys, real customer data, internal IPs or unredacted configs. Test restore in an isolated compatible cluster. Clearly label simulated activities.

## Repository
`architecture/` design; `day-wise-activities/` 30-day learning plan; `configuration/` sanitized examples; `cql/` schemas; `scripts/` audits/templates; `operations/` runbooks; `monitoring/` Prometheus/Grafana; `incidents/` RCA playbooks; `docs/` glossary/interview checklist.
