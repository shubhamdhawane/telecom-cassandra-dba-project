-- Approved learning environment only. Adjust DC and RF to actual topology.
CREATE KEYSPACE IF NOT EXISTS telecom
WITH replication = {'class': 'NetworkTopologyStrategy', 'DC1': 3}
AND durable_writes = true;
