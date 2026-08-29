import 'package:cloudna/features/chat/models/message.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_payload.freezed.dart';

part 'message_payload.g.dart';

@freezed
abstract class MessagePayload with _$MessagePayload {
  const MessagePayload._();

  const factory MessagePayload({
    @Default(2) int version,
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'text') required String text,
    @JsonKey(name: 'sender_id') required String senderId,
    @JsonKey(name: 'client_timestamp') required DateTime clientTimestamp,
    @JsonKey(name: 'last_edited_at') DateTime? lastEditedAt,
  }) = _MessagePayload;

  factory MessagePayload.fromJson(Map<String, dynamic> json) =>
      _$MessagePayloadFromJson(json);


}
