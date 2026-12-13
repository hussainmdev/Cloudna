create or replace function public.handle_update_user()
returns trigger
language plpgsql
security definer set search_path = public 
as $$
begin
  update public.users
  set 
    username = new.raw_user_meta_data->>'username',
    public_key = new.raw_user_meta_data->>'public_key'
  where id = new.id;
  
  return new;
end;
$$;

-- 2. Create the update trigger linked to the function
drop trigger if exists on_auth_user_updated on auth.users;

create trigger on_auth_user_updated
  after update of raw_user_meta_data on auth.users -- Fires ONLY when metadata changes
  for each row
  execute function public.handle_update_user();