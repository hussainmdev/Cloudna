-- Ensure messages table exists
create table if not exists public.messages (
  id uuid primary key default gen_random_uuid(),
  space_id uuid not null references public.spaces(id) on delete cascade,
  ciphertext text not null,
  created_at timestamptz not null default now()
);

-- Enable RLS
alter table public.messages enable row level security;

-- Set replica identity to FULL for Realtime filter support
alter table public.messages replica identity full;

-- Add table to Realtime publication
alter publication supabase_realtime add table public.messages;

-- Grant CRUD permissions to authenticated users
grant select, insert, update, delete on table public.messages to authenticated;
