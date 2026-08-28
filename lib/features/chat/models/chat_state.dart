import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_state.freezed.dart';

@freezed
abstract class ChatState with _$ChatState {
  const ChatState._();

  const factory ChatState({
    required bool isPartnerOnline,
    required bool isPartnerTyping
  }) = _ChatState;
}
