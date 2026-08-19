import 'package:cloudna/core/constants/supabase_tables.dart';
import 'package:cloudna/core/providers/supabase_client_provider.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/utils/app_logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'users_service.g.dart';

abstract class UsersService {
  Future<Result<bool, Object>> isUsernameAvailable(String username);
}

class SupabaseUsersService implements UsersService {
  final SupabaseClient supabaseClient;
  SupabaseUsersService(this.supabaseClient);

  @override
  Future<Result<bool, Object>> isUsernameAvailable(String username) async{
    try{
      print('Checking username availability for: $username');
      final result = await supabaseClient.from('users').select().eq('username', username).maybeSingle();
      print('Username availability check result: $result');
      return Success(result == null);
    } catch (e){
      AppLogger.error('error checking username', error: e);
      return Failure(e);
    }
  }
}

@riverpod
UsersService supabaseUsersService(Ref ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  return SupabaseUsersService(supabaseClient);
}