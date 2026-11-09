import 'package:cloudna/core/models/app_file.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_payload.freezed.dart';

part 'message_payload.g.dart';

@freezed
abstract class MessagePayload with _$MessagePayload {
  const MessagePayload._();

  const factory MessagePayload({
    @Default(3) int version,
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'text') String? text,
    @JsonKey(name: 'sender_id') required String senderId,
    @JsonKey(name: 'client_timestamp') required DateTime clientTimestamp,
    @JsonKey(name: 'last_edited_at') DateTime? lastEditedAt,
    @JsonKey(name: 'attachment') AppFile? attachment,
    @JsonKey(name: 'replied_to_id') String? repliedToId,
  }) = _MessagePayload;

  factory MessagePayload.fromJson(Map<String, dynamic> json) =>
      _$MessagePayloadFromJson(json);
}
