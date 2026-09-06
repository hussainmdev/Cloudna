import 'package:cloudna/features/chat/enums/composer_mode.dart';
import 'package:cloudna/features/chat/models/message.dart';
import 'package:cross_file/cross_file.dart';
import 'package:freezed_annotation/freezed_annotation.dart';


part 'composer_state.freezed.dart';

@freezed
abstract class ComposerState with _$ComposerState {
  const factory ComposerState({
    @Default(ComposerMode.none) ComposerMode mode,
    Message? attachedMessage,
    XFile? attachedImage,
  }) = _ComposerState;
}
