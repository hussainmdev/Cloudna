// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_pairing_request_use_case.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sendPairingRequestUseCase)
final sendPairingRequestUseCaseProvider = SendPairingRequestUseCaseProvider._();

final class SendPairingRequestUseCaseProvider
    extends
        $FunctionalProvider<
          SendPairingRequestUseCase,
          SendPairingRequestUseCase,
          SendPairingRequestUseCase
        >
    with $Provider<SendPairingRequestUseCase> {
  SendPairingRequestUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sendPairingRequestUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sendPairingRequestUseCaseHash();

  @$internal
  @override
  $ProviderElement<SendPairingRequestUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SendPairingRequestUseCase create(Ref ref) {
    return sendPairingRequestUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SendPairingRequestUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SendPairingRequestUseCase>(value),
    );
  }
}

String _$sendPairingRequestUseCaseHash() =>
    r'70803513cd195137f6e633ef87f87fbaf21c2941';
