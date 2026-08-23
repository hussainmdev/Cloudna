create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.users (id, user_tag, public_key)
  values (
    new.id,
    new.raw_user_meta_data ->> 'user_tag',
    new.raw_user_meta_data ->> 'public_key'
  );
  return new;
end;
$$ language plpgsql security definer;

create or replace trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();