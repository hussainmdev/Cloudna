ALTER TABLE public.users
ADD CONSTRAINT ck_crockford_8
CHECK (user_tag ~ '^[0-9A-HJKMNP-TV-Z]{8}$');
