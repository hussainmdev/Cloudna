// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_notifier_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The single owner of all chat UI state.
///
/// * Holds the [messages] list (via [AsyncNotifier]).
/// * Holds [ChatNotifierState] for loading / paging / jump / detached flags.
/// * Calls the repositories directly and reacts to the [Result] they return
///   (optimistic updates, rollbacks, etc.).

@ProviderFor(ChatNotifier)
final chatProvider = ChatNotifierProvider._();

/// The single owner of all chat UI state.
///
/// * Holds the [messages] list (via [AsyncNotifier]).
/// * Holds [ChatNotifierState] for loading / paging / jump / detached flags.
/// * Calls the repositories directly and reacts to the [Result] they return
///   (optimistic updates, rollbacks, etc.).
final class ChatNotifierProvider
    extends $AsyncNotifierProvider<ChatNotifier, ChatUIState> {
  /// The single owner of all chat UI state.
  ///
  /// * Holds the [messages] list (via [AsyncNotifier]).
  /// * Holds [ChatNotifierState] for loading / paging / jump / detached flags.
  /// * Calls the repositories directly and reacts to the [Result] they return
  ///   (optimistic updates, rollbacks, etc.).
  ChatNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatNotifierHash();

  @$internal
  @override
  ChatNotifier create() => ChatNotifier();
}

String _$chatNotifierHash() => r'a8b5aae906b2407ffe7734d31f64ca692588dce2';

/// The single owner of all chat UI state.
///
/// * Holds the [messages] list (via [AsyncNotifier]).
/// * Holds [ChatNotifierState] for loading / paging / jump / detached flags.
/// * Calls the repositories directly and reacts to the [Result] they return
///   (optimistic updates, rollbacks, etc.).

abstract class _$ChatNotifier extends $AsyncNotifier<ChatUIState> {
  FutureOr<ChatUIState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ChatUIState>, ChatUIState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ChatUIState>, ChatUIState>,
              AsyncValue<ChatUIState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
