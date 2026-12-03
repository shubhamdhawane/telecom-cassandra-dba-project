# Project Architecture

Synthetic event generators (subscriber, CDR, SMS, data usage, tower events, recharge, alerts) -> future Python ingestion client -> existing three-node Cassandra 4.0.13 cluster -> DBA operations (`cqlsh`, `nodetool`) and Prometheus/Grafana. Kafka/Spark/API integration is an optional future extension.

## Topology worksheet
| Alias | Sanitized host | DC | Rack | Status |
|---|---|---|---|---|
| node-1 | `<HOST_1>` | `<DC>` | `<RACK>` | Verify |
| node-2 | `<HOST_2>` | `<DC>` | `<RACK>` | Verify |
| node-3 | `<HOST_3>` | `<DC>` | `<RACK>` | Verify |

Record actual topology privately and sanitize before GitHub. Use NetworkTopologyStrategy for topology-aware replication. Choose RF and consistency from actual DC/rack and application requirements. Use bounded time buckets for time-series partitions. A three-node single-DC cluster is not multi-DC DR. Targets (not measured guarantees): all expected nodes UN, disk alerts defined, no sustained pending compactions/dropped messages, restore tested in isolation.
