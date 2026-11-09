import 'package:cloudna/core/models/app_file.dart';
import 'package:cloudna/features/chat/enums/message_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'message.freezed.dart';


@freezed
abstract class Message with _$Message {
  const Message._();

  const factory Message({
    required String id,
    String? text,
    required DateTime timestamp,
    required bool isMine,
    @Default(MessageStatus.sending) MessageStatus status,
    DateTime? lastEditedAt,
    AppFile? attachment,
    Message? repliedTo,
  }) = _Message;

}
