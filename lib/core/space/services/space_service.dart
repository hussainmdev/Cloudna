import 'package:cloudna/core/providers/supabase_client_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'space_service.g.dart';

@riverpod
ISpaceService spaceService(Ref ref) {
  final client = ref.read(supabaseClientProvider);
  return SpaceService(client);
}

abstract class ISpaceService {
  Future<void> sendPairingRequest({
    required String targetId,
    required String encryptedSpaceKey,
  });

  Future<(String id, String publicKeyBase64)?> getTargetByTag(String targetTag);
}

class SpaceService implements ISpaceService {
  final SupabaseClient _client;

  const SpaceService(this._client);

  @override
  Future<(String id, String publicKeyBase64)?> getTargetByTag(
    String targetTag,
  ) async {
    final response = await _client
        .from('users')
        .select('id, public_key')
        .eq('user_tag', targetTag)
        .maybeSingle();
    return response != null
        ? (response['id'] as String, response['public_key'] as String)
        : null;
  }

  @override
  Future<void> sendPairingRequest({
    required String targetId,
    required String encryptedSpaceKey,
  }) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('User not authenticated');
    }
    await _client.from('pairing_requests').insert({
      'initiator_id': userId,
      'target_id': targetId,
      'encrypted_space_key': encryptedSpaceKey,
    });
  }
}
