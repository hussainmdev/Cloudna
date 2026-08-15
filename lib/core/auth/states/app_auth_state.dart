import 'package:cloudna/core/shared/models/app_user.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloudna/core/auth/enums/auth_status.dart';

part 'app_auth_state.freezed.dart';

@freezed
abstract class AppAuthState with _$AppAuthState {
  const factory AppAuthState({
    required AuthStatus status,
    AppUser? user,
  }) = _AppAuthState;
}