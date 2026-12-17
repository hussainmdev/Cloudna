import 'package:cloudna/core/providers/supabase_client_provider.dart';
import 'package:cloudna/core/space/providers/space_state_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'chat_channel_provider.g.dart';

@riverpod
RealtimeChannel chatChannel(Ref ref) {
  final client = ref.read(supabaseClientProvider);
  final spaceId = ref.read(spaceStateProvider).value?.spaceId;
  final channel = client.channel(
    'chat:$spaceId',
    opts: const RealtimeChannelConfig(private: true),
  );
  ref.onDispose(() {
    client.removeChannel(channel);
  });
  return channel;
}
