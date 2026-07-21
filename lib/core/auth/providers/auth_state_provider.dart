import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/shared/models/app_user.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';


part 'auth_state_provider.g.dart';

@Riverpod(keepAlive: true)
Stream<AppUser?> authState(Ref ref){
  final repo = ref.watch(supabaseAuthServiceProvider);
  return repo.authStateChange.map((result) {
    return switch (result) {
      Success<AppUser?, Object> success => success.data,
      Failure<AppUser?, Object> failure => throw failure.error,
    };
  });
}