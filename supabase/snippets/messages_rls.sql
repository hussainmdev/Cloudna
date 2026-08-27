-- Drop old policies if they exist
drop policy if exists "space_members_can_select_messages" on public.messages;
drop policy if exists "space_members_can_insert_messages" on public.messages;
drop policy if exists "space_members_can_update_messages" on public.messages;
drop policy if exists "space_members_can_delete_messages" on public.messages;

-- 1. SELECT: Members can read messages in their space
create policy "space_members_can_select_messages"
on public.messages
for select
to authenticated
using (
  space_id in (select public.get_my_space_ids())
);

-- 2. INSERT: Members can post messages to their space
create policy "space_members_can_insert_messages"
on public.messages
for insert
to authenticated
with check (
  space_id in (select public.get_my_space_ids())
);

-- 3. UPDATE: Members can edit messages in their space
create policy "space_members_can_update_messages"
on public.messages
for update
to authenticated
using (
  space_id in (select public.get_my_space_ids())
)
with check (
  space_id in (select public.get_my_space_ids())
);

-- 4. DELETE: Members can delete messages from their space
create policy "space_members_can_delete_messages"
on public.messages
for delete
to authenticated
using (
  space_id in (select public.get_my_space_ids())
);