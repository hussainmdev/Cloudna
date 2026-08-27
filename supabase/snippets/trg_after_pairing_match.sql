create or replace function public.process_reciprocal_pairing_match()
returns trigger
language plpgsql
security definer
as $$
declare
  reciprocal_request record;
  created_space_id uuid;
begin

  select * into reciprocal_request
  from public.pairing_requests
  where initiator_id = new.target_id
    and target_id = new.initiator_id
  for update;

  if reciprocal_request.id is not null then

    insert into public.spaces default values
    returning id into created_space_id;

    insert into public.space_members (
      space_id,
      user_id,
      encrypted_space_key
    )
    values (
      created_space_id,
      new.initiator_id,
      new.encrypted_space_key
    );

     insert into public.space_members (
      space_id,
      user_id,
      encrypted_space_key
    )
    values (
      created_space_id,
      reciprocal_request.initiator_id,
      reciprocal_request.encrypted_space_key
    );

    delete from public.pairing_requests
    where id in (new.id, reciprocal_request.id);
  end if;
  return new;
end;
$$;


drop trigger if exists trg_after_pairing_match on public.pairing_requests;

create trigger trg_after_pairing_match
after insert on public.pairing_requests
for each row
execute function public.process_reciprocal_pairing_match();