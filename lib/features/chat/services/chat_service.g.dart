// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(chatService)
final chatServiceProvider = ChatServiceProvider._();

final class ChatServiceProvider
    extends $FunctionalProvider<IChatService, IChatService, IChatService>
    with $Provider<IChatService> {
  ChatServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatServiceHash();

  @$internal
  @override
  $ProviderElement<IChatService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  IChatService create(Ref ref) {
    return chatService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IChatService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IChatService>(value),
    );
  }
}

String _$chatServiceHash() => r'2ba135366bf09004aaa5dc95e574bd6f2fb466f5';
