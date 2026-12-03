USE telecom;
CREATE TABLE IF NOT EXISTS subscribers_by_id (
 subscriber_id text PRIMARY KEY, msisdn text, sim_status text,
 plan_id text, activation_date timestamp, updated_at timestamp
);
-- Synthetic sample only
INSERT INTO subscribers_by_id (subscriber_id,msisdn,sim_status,plan_id,activation_date,updated_at)
VALUES ('SUB-100001','9000000001','ACTIVE','PLAN-4G-UNL',toTimestamp(now()),toTimestamp(now()));
SELECT * FROM subscribers_by_id WHERE subscriber_id='SUB-100001';
