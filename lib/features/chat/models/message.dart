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

    /// Server `created_at`. Null until the server has confirmed the message.
    DateTime? createdAt,
  }) = _Message;

  /// Time used for ordering and page cursors.
  DateTime get sortTime => createdAt ?? timestamp;

}
