select 
  tgname as trigger_name,
  relname as table_name,
  proname as function_name
from pg_trigger
join pg_class on pg_trigger.tgrelid = pg_class.oid
join pg_proc on pg_trigger.tgfoid = pg_proc.oid
where relname in ('users', 'identities')
  and tgname not like 'pg_%';