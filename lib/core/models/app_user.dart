import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'app_user.freezed.dart';

@freezed
abstract class AppUser with _$AppUser {
  const factory AppUser({
    required String id,
    required String tag
  }) = _AppUser;

  factory AppUser.fromSupabaseUser(User user) {
    return AppUser(
      id: user.id,
      tag: user.userMetadata!['user_tag'] as String,
    );
  }
}
