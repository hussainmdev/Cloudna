import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/features/chat/models/message.dart';
import 'package:cloudna/features/chat/repos/chat_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'chat_notifier_provider.g.dart';

@Riverpod(keepAlive: true)
class ChatNotifier extends _$ChatNotifier {
  @override
  Stream<List<Message>> build() {
    final chatRepo = ref.watch(chatRepoProvider);
    if (chatRepo == null) {
      return Stream.value([]);
    }
    return chatRepo.watchEncryptedMessages().asyncMap((
      encryptedMessages,
    ) async {
      final decryptedMessages = <Message>[];
      final currentMessages = state.value ?? [];
      for (final encryptedMessage in encryptedMessages) {
        final index = currentMessages.indexWhere(
          (message) => message.id == encryptedMessage.id,
        );
        if (index != -1) {
          decryptedMessages.insert(
            0,
            currentMessages[index].copyWith(isSending: false),
          );
        } else {
          final result = await chatRepo.decryptMessage(encryptedMessage);
          switch (result) {
            case Success<Message, Object>(data: final message):
              decryptedMessages.insert(0, message);
              break;
            case Failure():
              break;
          }
        }
      }
      return decryptedMessages;
    });
  }

  void sendMessage(String text) async {
    final chatRepo = ref.read(chatRepoProvider);
    if (chatRepo == null) return;
    final uuid = const Uuid();
    final id = uuid.v4();
    final message = Message(
      id: id,
      text: text,
      timestamp: DateTime.now().toUtc(),
      isMine: true,
      isSending: true,
    );
    final previousMessages = state.value ?? [];
    state = AsyncValue.data([message, ...previousMessages]);
    final result = await chatRepo.sendMessage(message);
    switch (result) {
      case Success<void, Object>():
        break;
      case Failure():
        state = AsyncData(previousMessages);
        break;
    }
  }
}
