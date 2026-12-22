-- Keeps the free Render backend awake: Supabase calls its health check every 10 minutes.
-- Run once in Supabase -> SQL Editor; safe to run again (same job name = update).
-- pg_cron uses UTC: 22:00-17:50 UTC = 03:30-23:20 India time, about 620 of Render's 750 free hours a month.

create extension if not exists pg_cron;
create extension if not exists pg_net;

select cron.schedule(
    'keep-render-awake',
    '*/10 0-17,22,23 * * *',
    $$ select net.http_get(
           url := 'https://dairy-farm-api-36ea.onrender.com/actuator/health',
           timeout_milliseconds := 90000) $$
);

-- Weekly: drop job history older than 7 days so it doesn't fill the free 500 MB.
select cron.schedule(
    'clean-cron-history',
    '0 20 * * 0',
    $$ delete from cron.job_run_details where end_time < now() - interval '7 days' $$
);
