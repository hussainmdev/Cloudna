-- Migration unit 1: schema_changes
-- Transaction mode: transactional
-- Boundary reason: default

SET check_function_bodies = false;

CREATE EXTENSION pg_cron WITH SCHEMA pg_catalog;

CREATE TYPE public.member_status AS ENUM (
  'accepted',
  'invited',
  'declined'
);

CREATE TYPE public.space_status AS ENUM (
  'active',
  'pending'
);

CREATE FUNCTION public.cleanup_existing_initiator_requests()
  RETURNS TRIGGER
  LANGUAGE plpgsql
  SECURITY DEFINER
  SET search_path TO 'public', 'auth'
  AS $function$
begin
  -- Delete any prior unfulfilled requests created by this user
  delete from public.pairing_requests
  where initiator_id = new.initiator_id;

  return new;
end;
$function$;

CREATE FUNCTION public.get_my_space_ids()
  RETURNS SETOF uuid
  LANGUAGE sql
  STABLE
  SECURITY DEFINER
  SET search_path TO 'public'
  AS $function$
  select space_id 
  from public.space_members 
  where user_id = auth.uid();
$function$;

CREATE FUNCTION public.handle_new_user()
  RETURNS TRIGGER
  LANGUAGE plpgsql
  SECURITY DEFINER
  AS $function$
begin
  insert into public.users (id, user_tag, public_key)
  values (
    new.id,
    new.raw_user_meta_data ->> 'user_tag',
    new.raw_user_meta_data ->> 'public_key'
  );
  return new;
end;
$function$;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION public.handle_new_user();

CREATE FUNCTION public.handle_update_user()
  RETURNS TRIGGER
  LANGUAGE plpgsql
  SECURITY DEFINER
  SET search_path TO 'public'
  AS $function$
begin
  update public.users
  set 
    username = new.raw_user_meta_data->>'username',
    public_key = new.raw_user_meta_data->>'public_key'
  where id = new.id;
  
  return new;
end;
$function$;

CREATE FUNCTION public.process_reciprocal_pairing_match()
  RETURNS TRIGGER
  LANGUAGE plpgsql
  SECURITY DEFINER
  AS $function$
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
$function$;

CREATE TABLE public.messages (
  id         uuid                     DEFAULT gen_random_uuid() NOT NULL,
  space_id   uuid                     NOT NULL,
  ciphertext text                     NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE public.messages
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.messages
  REPLICA IDENTITY FULL;

ALTER TABLE public.messages
  ADD CONSTRAINT messages_pkey PRIMARY KEY (id);

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.messages TO anon;

GRANT ALL ON public.messages TO authenticated;

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.messages TO service_role;

CREATE POLICY space_members_can_delete_messages ON public.messages
  FOR DELETE
  TO authenticated
  USING ((space_id IN ( SELECT public.get_my_space_ids() AS get_my_space_ids)));

CREATE POLICY space_members_can_insert_messages ON public.messages
  FOR INSERT
  TO authenticated
  WITH CHECK ((space_id IN ( SELECT public.get_my_space_ids() AS get_my_space_ids)));

CREATE POLICY space_members_can_select_messages ON public.messages
  FOR SELECT
  TO authenticated
  USING ((space_id IN ( SELECT public.get_my_space_ids() AS get_my_space_ids)));

CREATE POLICY space_members_can_update_messages ON public.messages
  FOR UPDATE
  TO authenticated
  USING ((space_id IN ( SELECT public.get_my_space_ids() AS get_my_space_ids)))
  WITH CHECK ((space_id IN ( SELECT public.get_my_space_ids() AS get_my_space_ids)));

CREATE TABLE public.pairing_requests (
  id                  uuid                     DEFAULT gen_random_uuid() NOT NULL,
  initiator_id        uuid                     NOT NULL,
  target_id           uuid                     NOT NULL,
  encrypted_space_key text                     NOT NULL,
  created_at          timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE public.pairing_requests
  REPLICA IDENTITY FULL;

ALTER TABLE public.pairing_requests
  ADD CONSTRAINT pairing_requests_initiator_id_key UNIQUE (initiator_id);

ALTER TABLE public.pairing_requests
  ADD CONSTRAINT pairing_requests_pkey PRIMARY KEY (id);

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.pairing_requests TO anon;

GRANT INSERT, MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.pairing_requests TO authenticated;

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.pairing_requests TO service_role;

CREATE INDEX idx_pairingg_requests_created_at ON public.pairing_requests (created_at);

CREATE INDEX idx_pairing_requests_target ON public.pairing_requests (target_id, created_at);

CREATE TRIGGER trg_after_pairing_match
  AFTER INSERT ON public.pairing_requests
  FOR EACH ROW
  EXECUTE FUNCTION public.process_reciprocal_pairing_match();

CREATE TRIGGER trg_cleanup_existing_pairing_requests
  BEFORE INSERT ON public.pairing_requests
  FOR EACH ROW
  EXECUTE FUNCTION public.cleanup_existing_initiator_requests();

CREATE TABLE public.space_members (
  id                  uuid DEFAULT gen_random_uuid() NOT NULL,
  space_id            uuid NOT NULL,
  user_id             uuid NOT NULL,
  encrypted_space_key text NOT NULL
);

ALTER PUBLICATION supabase_realtime ADD TABLE public.messages, TABLE public.space_members;

CREATE POLICY "unpaired users can initiate requests to other unpaired users" ON public.pairing_requests
  FOR SELECT
  TO authenticated
  USING (((auth.uid() = initiator_id) AND (initiator_id <> target_id) AND (NOT (EXISTS ( SELECT 1
   FROM public.space_members
  WHERE (space_members.user_id = ANY (ARRAY[pairing_requests.initiator_id, pairing_requests.target_id])))))));

ALTER TABLE public.space_members
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.space_members
  ADD CONSTRAINT space_members_pkey PRIMARY KEY (id);

ALTER TABLE public.space_members
  ADD CONSTRAINT space_members_space_id_user_id_key UNIQUE (space_id, user_id);

ALTER TABLE public.space_members
  ADD CONSTRAINT space_members_user_id_key UNIQUE (user_id);

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.space_members TO anon;

GRANT MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE ON public.space_members TO authenticated;

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.space_members TO service_role;

CREATE POLICY "Enable users to view their own data only" ON public.space_members
  FOR SELECT
  TO authenticated
  USING ((( SELECT auth.uid() AS uid) = user_id));

CREATE TABLE public.spaces (
  id         uuid                     DEFAULT gen_random_uuid() NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE public.spaces
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.spaces
  ADD CONSTRAINT spaces_pkey PRIMARY KEY (id);

ALTER TABLE public.messages
  ADD CONSTRAINT messages_space_id_fkey FOREIGN KEY (space_id) REFERENCES public.spaces(id) ON DELETE CASCADE;

ALTER TABLE public.space_members
  ADD CONSTRAINT space_members_space_id_fkey FOREIGN KEY (space_id) REFERENCES public.spaces(id) ON UPDATE CASCADE ON DELETE CASCADE;

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.spaces TO anon;

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.spaces TO authenticated;

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.spaces TO service_role;

CREATE POLICY "Enable insert for authenticated users only" ON public.spaces
  FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY "users can view their spaces only" ON public.spaces
  FOR SELECT
  TO authenticated
  USING ((id IN ( SELECT space_members.space_id
   FROM public.space_members
  WHERE (space_members.user_id = auth.uid()))));

CREATE TABLE public.users (
  id         uuid                     NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  public_key text                     NOT NULL,
  user_tag   text                     NOT NULL
);

ALTER TABLE public.users
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.users
  ADD CONSTRAINT ck_crockford_8 CHECK (user_tag ~ '^[0-9A-HJKMNP-TV-Z]{8}$'::text);

ALTER TABLE public.users
  ADD CONSTRAINT users_id_fkey FOREIGN KEY (id) REFERENCES auth.users(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE public.users
  ADD CONSTRAINT users_pkey PRIMARY KEY (id);

ALTER TABLE public.pairing_requests
  ADD CONSTRAINT pairing_requests_initiator_id_fkey FOREIGN KEY (initiator_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE public.pairing_requests
  ADD CONSTRAINT pairing_requests_target_id_fkey FOREIGN KEY (target_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE public.space_members
  ADD CONSTRAINT space_members_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE public.users
  ADD CONSTRAINT users_public_key_key UNIQUE (public_key);

ALTER TABLE public.users
  ADD CONSTRAINT users_user_tag_check CHECK (length(user_tag) = 8);

GRANT MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE ON public.users TO anon;

GRANT MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE ON public.users TO authenticated;

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.users TO service_role;

CREATE POLICY "Enable read access for all users" ON public.users
  FOR SELECT
  TO anon, authenticated
  USING (true);