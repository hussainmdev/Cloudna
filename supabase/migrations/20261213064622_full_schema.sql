SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;


CREATE EXTENSION IF NOT EXISTS "pg_cron" WITH SCHEMA "pg_catalog";


COMMENT ON SCHEMA "public" IS 'standard public schema';



CREATE EXTENSION IF NOT EXISTS "pg_stat_statements" WITH SCHEMA "extensions";






CREATE EXTENSION IF NOT EXISTS "pgcrypto" WITH SCHEMA "extensions";






CREATE EXTENSION IF NOT EXISTS "supabase_vault" WITH SCHEMA "vault";






CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA "extensions";






CREATE OR REPLACE FUNCTION "public"."cleanup_existing_initiator_requests"() RETURNS "trigger"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public', 'auth'
    AS $$
begin
  -- Delete any prior unfulfilled requests created by this user
  delete from public.pairing_requests
  where initiator_id = new.initiator_id;

  return new;
end;
$$;


ALTER FUNCTION "public"."cleanup_existing_initiator_requests"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."get_my_space_ids"() RETURNS SETOF "uuid"
    LANGUAGE "sql" STABLE SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
  select space_id 
  from public.space_members 
  where user_id = auth.uid();
$$;


ALTER FUNCTION "public"."get_my_space_ids"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."handle_new_user"() RETURNS "trigger"
    LANGUAGE "plpgsql" SECURITY DEFINER
    AS $$
begin
  insert into public.users (id, user_tag, public_key)
  values (
    new.id,
    new.raw_user_meta_data ->> 'user_tag',
    new.raw_user_meta_data ->> 'public_key'
  );
  return new;
end;
$$;


ALTER FUNCTION "public"."handle_new_user"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."handle_update_user"() RETURNS "trigger"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
begin
  update public.users
  set 
    username = new.raw_user_meta_data->>'username',
    public_key = new.raw_user_meta_data->>'public_key'
  where id = new.id;
  
  return new;
end;
$$;


ALTER FUNCTION "public"."handle_update_user"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."process_reciprocal_pairing_match"() RETURNS "trigger"
    LANGUAGE "plpgsql" SECURITY DEFINER
    AS $$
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


ALTER FUNCTION "public"."process_reciprocal_pairing_match"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."rls_auto_enable"() RETURNS "event_trigger"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'pg_catalog'
    AS $$
DECLARE
  cmd record;
BEGIN
  FOR cmd IN
    SELECT *
    FROM pg_event_trigger_ddl_commands()
    WHERE command_tag IN ('CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO')
      AND object_type IN ('table','partitioned table')
  LOOP
     IF cmd.schema_name IS NOT NULL AND cmd.schema_name IN ('public') AND cmd.schema_name NOT IN ('pg_catalog','information_schema') AND cmd.schema_name NOT LIKE 'pg_toast%' AND cmd.schema_name NOT LIKE 'pg_temp%' THEN
      BEGIN
        EXECUTE format('alter table if exists %s enable row level security', cmd.object_identity);
        RAISE LOG 'rls_auto_enable: enabled RLS on %', cmd.object_identity;
      EXCEPTION
        WHEN OTHERS THEN
          RAISE LOG 'rls_auto_enable: failed to enable RLS on %', cmd.object_identity;
      END;
     ELSE
        RAISE LOG 'rls_auto_enable: skip % (either system schema or not in enforced list: %.)', cmd.object_identity, cmd.schema_name;
     END IF;
  END LOOP;
END;
$$;


ALTER FUNCTION "public"."rls_auto_enable"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."update_last_edited_timestamp"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    AS $$
BEGIN
    NEW.last_edited_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."update_last_edited_timestamp"() OWNER TO "postgres";

SET default_tablespace = '';

SET default_table_access_method = "heap";


CREATE TABLE IF NOT EXISTS "public"."files" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "space_id" "uuid" NOT NULL,
    "metadata" "text" NOT NULL
);


ALTER TABLE "public"."files" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."messages" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "space_id" "uuid" NOT NULL,
    "ciphertext" "text" NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "last_edited_at" timestamp with time zone,
    "attachment_id" "uuid",
    "replied_to_id" "uuid"
);

ALTER TABLE ONLY "public"."messages" REPLICA IDENTITY FULL;


ALTER TABLE "public"."messages" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."pairing_requests" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "initiator_id" "uuid" NOT NULL,
    "target_id" "uuid" NOT NULL,
    "encrypted_space_key" "text" NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);

ALTER TABLE ONLY "public"."pairing_requests" REPLICA IDENTITY FULL;


ALTER TABLE "public"."pairing_requests" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."space_members" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "space_id" "uuid" NOT NULL,
    "user_id" "uuid" NOT NULL,
    "encrypted_space_key" "text" NOT NULL
);


ALTER TABLE "public"."space_members" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."spaces" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


ALTER TABLE "public"."spaces" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."users" (
    "id" "uuid" NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "public_key" "text" NOT NULL,
    "user_tag" "text" NOT NULL,
    CONSTRAINT "ck_crockford_8" CHECK (("user_tag" ~ '^[0-9A-HJKMNP-TV-Z]{8}$'::"text")),
    CONSTRAINT "users_user_tag_check" CHECK (("length"("user_tag") = 8))
);


ALTER TABLE "public"."users" OWNER TO "postgres";


ALTER TABLE ONLY "public"."files"
    ADD CONSTRAINT "files_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."messages"
    ADD CONSTRAINT "messages_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."pairing_requests"
    ADD CONSTRAINT "pairing_requests_initiator_id_key" UNIQUE ("initiator_id");



ALTER TABLE ONLY "public"."pairing_requests"
    ADD CONSTRAINT "pairing_requests_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."space_members"
    ADD CONSTRAINT "space_members_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."space_members"
    ADD CONSTRAINT "space_members_space_id_user_id_key" UNIQUE ("space_id", "user_id");



ALTER TABLE ONLY "public"."space_members"
    ADD CONSTRAINT "space_members_user_id_key" UNIQUE ("user_id");



ALTER TABLE ONLY "public"."spaces"
    ADD CONSTRAINT "spaces_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."users"
    ADD CONSTRAINT "users_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."users"
    ADD CONSTRAINT "users_public_key_key" UNIQUE ("public_key");



CREATE INDEX "idx_pairing_requests_target" ON "public"."pairing_requests" USING "btree" ("target_id", "created_at");



CREATE INDEX "idx_pairingg_requests_created_at" ON "public"."pairing_requests" USING "btree" ("created_at");



CREATE OR REPLACE TRIGGER "trg_after_pairing_match" AFTER INSERT ON "public"."pairing_requests" FOR EACH ROW EXECUTE FUNCTION "public"."process_reciprocal_pairing_match"();



CREATE OR REPLACE TRIGGER "trg_cleanup_existing_pairing_requests" BEFORE INSERT ON "public"."pairing_requests" FOR EACH ROW EXECUTE FUNCTION "public"."cleanup_existing_initiator_requests"();



CREATE OR REPLACE TRIGGER "trigger_update_timestamp" BEFORE UPDATE ON "public"."messages" FOR EACH ROW EXECUTE FUNCTION "public"."update_last_edited_timestamp"();



ALTER TABLE ONLY "public"."files"
    ADD CONSTRAINT "files_space_id_fkey" FOREIGN KEY ("space_id") REFERENCES "public"."spaces"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."messages"
    ADD CONSTRAINT "messages_attachment_id_fkey" FOREIGN KEY ("attachment_id") REFERENCES "public"."files"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."messages"
    ADD CONSTRAINT "messages_replied_to_id_fkey" FOREIGN KEY ("replied_to_id") REFERENCES "public"."messages"("id");



ALTER TABLE ONLY "public"."messages"
    ADD CONSTRAINT "messages_space_id_fkey" FOREIGN KEY ("space_id") REFERENCES "public"."spaces"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."pairing_requests"
    ADD CONSTRAINT "pairing_requests_initiator_id_fkey" FOREIGN KEY ("initiator_id") REFERENCES "public"."users"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."pairing_requests"
    ADD CONSTRAINT "pairing_requests_target_id_fkey" FOREIGN KEY ("target_id") REFERENCES "public"."users"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."space_members"
    ADD CONSTRAINT "space_members_space_id_fkey" FOREIGN KEY ("space_id") REFERENCES "public"."spaces"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."space_members"
    ADD CONSTRAINT "space_members_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."users"
    ADD CONSTRAINT "users_id_fkey" FOREIGN KEY ("id") REFERENCES "auth"."users"("id") ON UPDATE CASCADE ON DELETE CASCADE;



CREATE POLICY "Enable insert for authenticated users only" ON "public"."spaces" FOR INSERT TO "authenticated" WITH CHECK (true);



CREATE POLICY "Enable read access for all users" ON "public"."users" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "Enable users to view their own data only" ON "public"."space_members" FOR SELECT TO "authenticated" USING ((( SELECT "auth"."uid"() AS "uid") = "user_id"));



ALTER TABLE "public"."files" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."messages" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."pairing_requests" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "space members can add files" ON "public"."files" FOR INSERT TO "authenticated" WITH CHECK ((EXISTS ( SELECT 1
   FROM "public"."space_members" "sm"
  WHERE (("sm"."space_id" = "files"."space_id") AND ("sm"."user_id" = "auth"."uid"())))));



CREATE POLICY "space members can delete files" ON "public"."files" FOR DELETE TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."space_members" "sm"
  WHERE (("sm"."space_id" = "files"."space_id") AND ("sm"."user_id" = "auth"."uid"())))));



ALTER TABLE "public"."space_members" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "space_members can read files" ON "public"."files" FOR SELECT TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."space_members" "sm"
  WHERE (("sm"."space_id" = "files"."space_id") AND ("sm"."user_id" = "auth"."uid"())))));



CREATE POLICY "space_members_can_delete_messages" ON "public"."messages" FOR DELETE TO "authenticated" USING (("space_id" IN ( SELECT "public"."get_my_space_ids"() AS "get_my_space_ids")));



CREATE POLICY "space_members_can_insert_messages" ON "public"."messages" FOR INSERT TO "authenticated" WITH CHECK (("space_id" IN ( SELECT "public"."get_my_space_ids"() AS "get_my_space_ids")));



CREATE POLICY "space_members_can_select_messages" ON "public"."messages" FOR SELECT TO "authenticated" USING (("space_id" IN ( SELECT "public"."get_my_space_ids"() AS "get_my_space_ids")));



CREATE POLICY "space_members_can_update_messages" ON "public"."messages" FOR UPDATE TO "authenticated" USING (("space_id" IN ( SELECT "public"."get_my_space_ids"() AS "get_my_space_ids"))) WITH CHECK (("space_id" IN ( SELECT "public"."get_my_space_ids"() AS "get_my_space_ids")));



ALTER TABLE "public"."spaces" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "unpaird users can initiate requests for other unpaird users" ON "public"."pairing_requests" FOR INSERT WITH CHECK ((("auth"."uid"() = "initiator_id") AND ("initiator_id" <> "target_id") AND (NOT (EXISTS ( SELECT 1
   FROM "public"."space_members"
  WHERE ("space_members"."user_id" = ANY (ARRAY["pairing_requests"."initiator_id", "pairing_requests"."target_id"])))))));



ALTER TABLE "public"."users" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "users can view their spaces only" ON "public"."spaces" FOR SELECT TO "authenticated" USING (("id" IN ( SELECT "space_members"."space_id"
   FROM "public"."space_members"
  WHERE ("space_members"."user_id" = "auth"."uid"()))));


ALTER PUBLICATION "supabase_realtime" OWNER TO "postgres";


ALTER PUBLICATION "supabase_realtime" ADD TABLE ONLY "public"."messages";


ALTER PUBLICATION "supabase_realtime" ADD TABLE ONLY "public"."space_members";



GRANT USAGE ON SCHEMA "public" TO "postgres";
GRANT USAGE ON SCHEMA "public" TO "anon";
GRANT USAGE ON SCHEMA "public" TO "authenticated";
GRANT USAGE ON SCHEMA "public" TO "service_role";



GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE "public"."files" TO "anon";
GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN ON TABLE "public"."files" TO "authenticated";
GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE "public"."files" TO "service_role";



GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE "public"."messages" TO "anon";
GRANT ALL ON TABLE "public"."messages" TO "authenticated";
GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE "public"."messages" TO "service_role";



GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE "public"."pairing_requests" TO "anon";
GRANT INSERT,REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE "public"."pairing_requests" TO "authenticated";
GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE "public"."pairing_requests" TO "service_role";



GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE "public"."space_members" TO "anon";
GRANT SELECT,REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE "public"."space_members" TO "authenticated";
GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE "public"."space_members" TO "service_role";



GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE "public"."spaces" TO "anon";
GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE "public"."spaces" TO "authenticated";
GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE "public"."spaces" TO "service_role";



GRANT SELECT,REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE "public"."users" TO "anon";
GRANT SELECT,REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE "public"."users" TO "authenticated";
GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE "public"."users" TO "service_role";









ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON SEQUENCES TO "postgres";






ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON FUNCTIONS TO "postgres";






ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON TABLES TO "postgres";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLES TO "anon";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLES TO "authenticated";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLES TO "service_role";

-- Objects outside the public schema, which `supabase db dump` leaves out

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

CREATE EVENT TRIGGER ensure_rls ON ddl_command_end
  WHEN TAG IN ('CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO')
  EXECUTE FUNCTION public.rls_auto_enable();

-- Storage
INSERT INTO storage.buckets (id, name, public)
VALUES ('files', 'files', false)
ON CONFLICT (id) DO NOTHING;

CREATE POLICY "Members can read files" ON storage.objects
  FOR SELECT TO authenticated
  USING (
  bucket_id = 'files' AND EXISTS (
    SELECT 1
    FROM public.files f
    JOIN public.space_members sm ON sm.space_id = f.space_id
    WHERE f.id::text = objects.name AND sm.user_id = auth.uid()
  )
);

CREATE POLICY "Members can upload files" ON storage.objects
  FOR INSERT TO public
  WITH CHECK (
  bucket_id = 'files' AND EXISTS (
    SELECT 1
    FROM public.files f
    JOIN public.space_members sm ON sm.space_id = f.space_id
    WHERE f.id::text = objects.name AND sm.user_id = auth.uid()
  )
);

CREATE POLICY "Members can delete files" ON storage.objects
  FOR DELETE TO public
  USING (
  bucket_id = 'files' AND EXISTS (
    SELECT 1
    FROM public.files f
    JOIN public.space_members sm ON sm.space_id = f.space_id
    WHERE f.id::text = objects.name AND sm.user_id = auth.uid()
  )
);

-- Scheduled jobs
SELECT cron.schedule(
  'purge-stale-pairing-requests',
  '* * * * *',
  $$delete from public.pairing_requests where created_at < (now() - interval '10 minutes')$$
);
