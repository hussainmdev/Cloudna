alter table public.users
add constraint username_format_check
check (username ~ '^[a-zA-Z0-9_]{3,20}$');