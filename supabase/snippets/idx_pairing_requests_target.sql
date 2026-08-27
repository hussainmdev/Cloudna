create index idx_pairing_requests_target
on public.pairing_requests (target_id, created_at);