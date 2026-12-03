USE telecom;
CREATE TABLE IF NOT EXISTS data_usage_by_subscriber_day (
 subscriber_id text,usage_date date,event_time timestamp,session_id timeuuid,
 cell_id text,bytes_uploaded bigint,bytes_downloaded bigint,access_type text,
 PRIMARY KEY ((subscriber_id,usage_date),event_time,session_id)
) WITH CLUSTERING ORDER BY (event_time DESC,session_id DESC);
