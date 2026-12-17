-- Online and typing use the private channel 'chat:<space_id>'.
DROP POLICY IF EXISTS "space_members_can_receive_chat_events" ON "realtime"."messages";
DROP POLICY IF EXISTS "space_members_can_send_chat_events" ON "realtime"."messages";

CREATE POLICY "space_members_can_receive_chat_events" ON "realtime"."messages"
  FOR SELECT
  TO "authenticated"
  USING (((EXTENSION = ANY (ARRAY['broadcast'::text, 'presence'::text])) AND (( SELECT realtime.topic() AS topic) IN ( SELECT ('chat:'::text || (space_id.space_id)::text)
   FROM public.get_my_space_ids() space_id(space_id)))));

CREATE POLICY "space_members_can_send_chat_events" ON "realtime"."messages"
  FOR INSERT
  TO "authenticated"
  WITH CHECK (((extension = ANY (ARRAY['broadcast'::text, 'presence'::text])) AND (( SELECT realtime.topic() AS topic) IN ( SELECT ('chat:'::text || (space_id.space_id)::text)
   FROM public.get_my_space_ids() space_id(space_id)))));
