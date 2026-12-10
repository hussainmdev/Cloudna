import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/space/use-cases/send_pairing_request_use_case.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pairing_request_controller.g.dart';

@riverpod
class PairingRequestController extends _$PairingRequestController {
  @override
  FutureOr<String?> build() {
    return null;
  }

  Future<void> sendPairingRequest(String tag) async {
    state = const AsyncLoading();
    final result = await ref.read(sendPairingRequestUseCaseProvider).call(targetTag: tag);
    switch (result) {
      case Success<void, Object> _:
        state = AsyncData(tag);
      case Failure failure:
        state = AsyncError(failure.error, StackTrace.empty);
    }
  }
}
