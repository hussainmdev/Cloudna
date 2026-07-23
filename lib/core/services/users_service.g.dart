// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'users_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(supabaseUsersService)
final supabaseUsersServiceProvider = SupabaseUsersServiceProvider._();

final class SupabaseUsersServiceProvider
    extends $FunctionalProvider<UsersService, UsersService, UsersService>
    with $Provider<UsersService> {
  SupabaseUsersServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'supabaseUsersServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$supabaseUsersServiceHash();

  @$internal
  @override
  $ProviderElement<UsersService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UsersService create(Ref ref) {
    return supabaseUsersService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UsersService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UsersService>(value),
    );
  }
}

String _$supabaseUsersServiceHash() =>
    r'2300c110fa2fb4509b1e437cb1cb8b48010772cf';
