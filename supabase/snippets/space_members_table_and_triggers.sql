create type member_status as enum ('accepted', 'invited', 'declined');

create table public.space_members (
    id uuid primary key default gen_random_uuid(),
    space_id uuid not null references public.spaces(id) on delete cascade,
    user_id uuid not null references public.users(id) on delete cascade,
    status member_status not null default 'invited',
    encrypted_space_key text not null,
    unique(space_id, user_id)
);

-- 3. Constraint: A user can belong to ONLY ONE space at a time
-- (Ignores 'declined' memberships so users can be invited to or create another space)
create unique index unique_single_space_per_user 
on public.space_members (user_id) 
where status in ('accepted', 'invited');

-- 4. Trigger: Enforce MAX 2 members per space
create or replace function public.enforce_max_space_members()
returns trigger as $$
declare
    v_member_count int;
begin
    select count(*)
    into v_member_count
    from public.space_members
    where space_id = new.space_id;

    if v_member_count >= 2 then
        raise exception 'Space % is full. Maximum of 2 members allowed.', new.space_id;
    end if;

    return new;
end;
$$ language plpgsql;

create trigger tr_check_max_space_members
before insert on public.space_members
for each row
execute function public.enforce_max_space_members();

-- 1. Trigger function to delete the space when an invite is declined
create or replace function public.handle_space_member_declined()
returns trigger as $$
begin
    -- Check if status transitioned to 'declined'
    if new.status = 'declined' and old.status = 'invited' then
        -- Deleting the space automatically cascades and deletes all space_members rows
        delete from public.spaces
        where id = new.space_id;
    end if;

    return new;
end;
$$ language plpgsql security definer;

-- 2. Attach trigger to space_members
create trigger tr_delete_space_on_decline
after update on public.space_members
for each row
execute function public.handle_space_member_declined();


create or replace function public.handle_space_activation()
returns trigger as $$
declare
    v_accepted_count int;
begin
    if new.status = 'accepted' and old.status = 'invited' then
        select count(*)
        into v_accepted_count
        from public.space_members
        where space_id = new.space_id
          and status = 'accepted';

        if v_accepted_count = 2 then
            update public.spaces
            set status = 'active'
            where id = new.space_id;
        end if;
    end if;

    return new;
end;
$$ language plpgsql security definer;

create trigger tr_activate_space_on_accept
after update on public.space_members
for each row
execute function public.handle_space_activation();