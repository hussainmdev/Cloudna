// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_channel_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(chatChannel)
final chatChannelProvider = ChatChannelProvider._();

final class ChatChannelProvider
    extends
        $FunctionalProvider<RealtimeChannel, RealtimeChannel, RealtimeChannel>
    with $Provider<RealtimeChannel> {
  ChatChannelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatChannelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatChannelHash();

  @$internal
  @override
  $ProviderElement<RealtimeChannel> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RealtimeChannel create(Ref ref) {
    return chatChannel(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RealtimeChannel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RealtimeChannel>(value),
    );
  }
}

String _$chatChannelHash() => r'eb5b5b020339587575139917f5f79262a1cd0c21';
