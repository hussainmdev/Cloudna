create or replace function public.cleanup_existing_initiator_requests()
returns trigger
language plpgsql
security definer
set search_path = public, auth
as $$
begin
  -- Delete any prior unfulfilled requests created by this user
  delete from public.pairing_requests
  where initiator_id = new.initiator_id;

  return new;
end;
$$;

drop trigger if exists trg_cleanup_existing_pairing_requests on public.pairing_requests;

create trigger trg_cleanup_existing_pairing_requests
before insert on public.pairing_requests
for each row
execute function public.cleanup_existing_initiator_requests();