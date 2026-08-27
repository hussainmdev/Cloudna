select 
  event_object_table as table_name,
  trigger_name,
  action_timing,
  event_manipulation as event,
  action_statement,
  'drop trigger if exists ' || quote_ident(trigger_name) || ' on public.' || quote_ident(event_object_table) || ' cascade;' as drop_command
from information_schema.triggers
where trigger_schema = 'public'
order by event_object_table, trigger_name;