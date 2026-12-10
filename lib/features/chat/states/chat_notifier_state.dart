import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_notifier_state.freezed.dart';

@freezed
abstract class ChatNotifierState with _$ChatNotifierState {
  const factory ChatNotifierState({
    @Default(false) bool isLoadingOlder,
    @Default(false) bool isLoadingNewer,
    @Default(true) bool hasOlder,
    @Default(true) bool hasNewer,
    @Default(false) bool detachedMode,
    String? jumpedToMessageId,
    @Default(false) bool highlightJumpedTo,
  }) = _ChatNotifierState;
}
