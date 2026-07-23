import 'package:cloudna/core/auth/providers/supabase_client_provider.dart';
import 'package:cloudna/core/shared/models/app_user.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_service.g.dart';

abstract class AuthService {
  Future<Result<void, Object>> signInWithEmail({
    required String email,
    required String password,
  });

  Future<Result<void, Object>> signUpWithEmail({
    required String email,
    required String password,
    String? name,
    required String username,
  });

  Future<Result<void, Object>> signOut();

  Stream<Result<AppUser?, Object>> get authStateChange;
}

class SupabaseAuthService implements AuthService {
  final GoTrueClient authClient;

  SupabaseAuthService(this.authClient);

  @override
  Stream<Result<AppUser?, Object>> get authStateChange async* {
    try {
      await for (final event in authClient.onAuthStateChange) {
        final session = event.session;
        if (session != null) {
          final user = AppUser.fromSupabaseUser(session.user);
          yield Success<AppUser, Object>(user);
        } else {
          yield Success(null);
        }
      }
    } catch (e) {
      yield Failure(e);
    }
  }

  @override
  Future<Result<void, Object>> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      await authClient.signInWithPassword(password: password, email: email);
      return Success(null);
    } catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<void, Object>> signOut() async {
    try {
      await authClient.signOut();
      return Success(null);
    } catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<void, Object>> signUpWithEmail({
    required String email,
    required String password,
    String? name,
    required String username,
  }) async {
    try {
      await authClient.signUp(
        password: password,
        email: email,
        data: {'name': name, 'username': username},
      );
      return Success(null);
    } catch (e) {
      return Failure(e);
    }
  }
}

@riverpod
AuthService supabaseAuthService(Ref ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  return SupabaseAuthService(supabaseClient.auth);
}
