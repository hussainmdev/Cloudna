import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'app_user.freezed.dart';

@freezed
abstract class AppUser with _$AppUser {
  const factory AppUser({
    required String id,
    required String email,
    required String name,
    required String username,
    required String bio,
    required String avatarUrl,
  }) = _AppUser;

  factory AppUser.fromSupabaseUser(User user) {
    return AppUser(
      id: user.id,
      email: user.email ?? '',
      name: user.userMetadata?['name'] ?? '',
      username: user.userMetadata?['username'] ?? '',
      bio: user.userMetadata?['bio'] ?? '',
      avatarUrl: user.userMetadata?['avatar_url'] ?? '',
    );
  }
}
