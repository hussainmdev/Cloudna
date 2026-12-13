create extension if not exists pg_cron;

select cron.unschedule('purge-stale-pairing-requests')
where exists (
  select 1 from cron.job where jobname = 'purge-stale-pairing-requests'
);

select cron.schedule(
  'purge-stale-pairing-requests',
  '* * * * *', -- Runs every minute
  $$delete from public.pairing_requests where created_at < (now() - interval '10 minutes')$$
);