// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_realtime_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ChatRealtime)
final chatRealtimeProvider = ChatRealtimeProvider._();

final class ChatRealtimeProvider
    extends $AsyncNotifierProvider<ChatRealtime, ChatState> {
  ChatRealtimeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatRealtimeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatRealtimeHash();

  @$internal
  @override
  ChatRealtime create() => ChatRealtime();
}

String _$chatRealtimeHash() => r'0e76f13772d03a1269b7f2ddd903e3d0005ebab3';

abstract class _$ChatRealtime extends $AsyncNotifier<ChatState> {
  FutureOr<ChatState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ChatState>, ChatState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ChatState>, ChatState>,
              AsyncValue<ChatState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
