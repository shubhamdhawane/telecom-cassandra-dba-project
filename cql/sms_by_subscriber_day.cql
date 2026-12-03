USE telecom;
CREATE TABLE IF NOT EXISTS sms_by_subscriber_day (
 subscriber_id text,event_date date,event_time timestamp,message_id timeuuid,
 destination_number text,delivery_status text,cell_id text,
 PRIMARY KEY ((subscriber_id,event_date),event_time,message_id)
) WITH CLUSTERING ORDER BY (event_time DESC,message_id DESC);
