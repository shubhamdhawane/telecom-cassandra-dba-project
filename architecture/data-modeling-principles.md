# Telecom Data Modeling

Start with query patterns: subscriber profile by ID; subscriber CDRs by day; SMS by subscriber/day; data usage by subscriber/time bucket; tower alerts by tower/day; recharge history by subscriber.

Design one table per access pattern where needed. Partition keys distribute data; clustering columns order rows within partitions. Estimate worst-case partition size and use time buckets/shards for hot subscribers. Avoid routine ALLOW FILTERING, unbounded partitions and relational join assumptions. Validate with synthetic load.
