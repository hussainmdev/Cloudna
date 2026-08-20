import 'package:cloudna/core/providers/supabase_client_provider.dart';
import 'package:cloudna/core/shared/models/app_user.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/utils/app_logger.dart';
import 'package:cloudna/core/utils/error_mapper.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_service.g.dart';

abstract class AuthService {
  Future<Result<void, Object>> logIn({
    required String username,
    required String password,
  });

  Future<Result<void, Object>> register({
    required String password,
    required String username,
    required String publicKeyBase64,
  });

  Future<Result<void, Object>> logOut();

  Future<Result<void, Object>> updateUser({
    String? username,
    String? publicKeyBase64,
  });

  Stream<Result<AppUser?, Object>> get authStateChange;

  AppUser? get currentUser;
  String? get publicKeyBase64;
}

class SupabaseAuthService implements AuthService {
  final GoTrueClient authClient;

  SupabaseAuthService(this.authClient);

  @override
  String? get publicKeyBase64 => authClient.currentUser?.userMetadata?['public_key'] as String?;
  @override
  Future<Result<void, Object>> updateUser({
    String? username,
    String? publicKeyBase64,
  }) async {
    try {
      final updates = <String, dynamic>{};
      if (username != null) {
        updates['username'] = username;
      }
      if (publicKeyBase64 != null) {
        updates['public_key'] = publicKeyBase64;
      }
      await authClient.updateUser(UserAttributes(data: updates));
      return Success(null);
    } catch (e, stackTrace) {
      AppLogger.error('Error updating user', error: e, stackTrace: stackTrace);
      return Failure(ErrorMapper.map(e));
    }
  }

  @override
  AppUser? get currentUser {
    if (authClient.currentUser == null) {
      return null;
    }
    return AppUser.fromSupabaseUser(authClient.currentUser!);
  }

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
      AppLogger.error('Error in authStateChange stream', error: e);
      yield Failure(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<void, Object>> logIn({
    required String username,
    required String password,
  }) async {
    try {
      await authClient.signInWithPassword(
        password: password,
        email: '$username@users.cloudna.space',
      );
      return Success(null);
    } catch (e) {
      AppLogger.error('Error occurred while logging in', error: e);
      return Failure(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<void, Object>> logOut() async {
    try {
      await authClient.signOut();
      return Success(null);
    } catch (e) {
      AppLogger.error('Error occurred while logging out', error: e);
      return Failure(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<void, Object>> register({
    required String password,
    required String username,
    required String publicKeyBase64,
  }) async {
    try {
      await authClient.signUp(
        password: password,
        email: '$username@users.cloudna.space',
        data: {'username': username, 'public_key': publicKeyBase64},
      );
      print('called register');
      return Success(null);
    } catch (e) {
      AppLogger.error('Error occurred while registering', error: e);
      return Failure(ErrorMapper.map(e));
    }
  }
}

@riverpod
AuthService supabaseAuthService(Ref ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  return SupabaseAuthService(supabaseClient.auth);
}
