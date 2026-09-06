import 'package:cloudna/features/chat/enums/composer_mode.dart';
import 'package:cloudna/features/chat/models/message.dart';
import 'package:cloudna/features/chat/states/composer_state.dart';
import 'package:cross_file/cross_file.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'composer_state_provider.g.dart';

@riverpod
class ComposerStateNotifier extends _$ComposerStateNotifier {
  @override
  ComposerState build() {
    return const ComposerState();
  }

  void startEditing(Message message) {
    state = state.copyWith(
      mode: ComposerMode.editing,
      attachedMessage: message,
    );
  }

  void startReplying(Message message) {
    state = state.copyWith(
      mode: ComposerMode.replying,
      attachedMessage: message,
    );
  }

  void attachImage(XFile image) {
    state = state.copyWith(
      attachedImage: image,
    );
  }

  void removeImage(){
    state = state.copyWith(
      attachedImage: null,
    );
  }

  void resetMode(){
    state = state.copyWith(
      mode: ComposerMode.none,
      attachedMessage: null,
    );
  }

  void reset() {
    state = const ComposerState();
  }
}
