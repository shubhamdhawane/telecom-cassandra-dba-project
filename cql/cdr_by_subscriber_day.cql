USE telecom;
-- Validate daily volume and partition size; add sharding if a subscriber is very busy.
CREATE TABLE IF NOT EXISTS cdr_by_subscriber_day (
 subscriber_id text, event_date date, event_time timestamp, event_id timeuuid,
 called_number text, call_duration_seconds int, cell_id text, call_status text,
 PRIMARY KEY ((subscriber_id,event_date),event_time,event_id)
) WITH CLUSTERING ORDER BY (event_time DESC,event_id DESC);
-- Synthetic sample
INSERT INTO cdr_by_subscriber_day (subscriber_id,event_date,event_time,event_id,called_number,call_duration_seconds,cell_id,call_status)
VALUES ('SUB-100001','2026-12-03',toTimestamp(now()),now(),'9000000002',125,'CELL-NAG-001','COMPLETED');
