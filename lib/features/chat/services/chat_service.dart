import 'package:cloudna/core/providers/supabase_client_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'chat_service.g.dart';

@riverpod
IChatService chatService(Ref ref) {
  final client = ref.read(supabaseClientProvider);
  return ChatService(client);
}

abstract class IChatService {
  Future<void> sendMessage({
    required String ciphertext,
    required String spaceId,
    required String messageId,
  });
}

class ChatService implements IChatService {
  final SupabaseClient _client;

  const ChatService(this._client);

  @override
  Future<void> sendMessage({
    required String ciphertext,
    required String spaceId,
    required String messageId,
  }) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('User not authenticated');
    }
    await _client.from('messages').insert({
      'id': messageId,
      'space_id': spaceId,
      'ciphertext': ciphertext,
    });
  }
}
