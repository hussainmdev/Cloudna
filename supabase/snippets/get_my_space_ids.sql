create or replace function public.get_my_space_ids()
returns setof uuid
language sql
security definer
set search_path = public
stable
as $$
  select space_id 
  from public.space_members 
  where user_id = auth.uid();
$$;