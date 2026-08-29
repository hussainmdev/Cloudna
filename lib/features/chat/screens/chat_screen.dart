import 'package:cloudna/core/widgets/logout_dialog.dart';
import 'package:cloudna/features/chat/enums/message_action.dart';
import 'package:cloudna/features/chat/providers/chat_realtime_provider.dart';
import 'package:cloudna/features/chat/widgets/chat_bubble.dart';
import 'package:cloudna/features/chat/widgets/message_composer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:cloudna/features/chat/providers/chat_notifier_provider.dart';

class ChatScreen extends HookConsumerWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final messages = ref.watch(chatProvider).value;
    final isLoadingMessages = ref.watch(chatProvider).isLoading;
    final isOnline = ref.watch(
      chatRealtimeProvider.select(
        (state) => state.value?.isPartnerOnline ?? false,
      ),
    );
    final isTyping = ref.watch(
      chatRealtimeProvider.select(
        (state) => state.value?.isPartnerTyping ?? false,
      ),
    );
    final editingMessageId = useState('');
    final editingMessageText = messages?.where((m) => m.id == editingMessageId.value).firstOrNull?.text;

    Future<bool> showDeleteDialog() async {
      return await showDialog(
        requestFocus: false,
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Delete Message'),
          content: Text('Are you sure you want to delete this message?'),
          actions: [
            TextButton(
              onPressed: () {
                context.pop(false);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                context.pop(true);
              },
              child: const Text('Delete'),
            ),
          ],
        ),
      );
    }

    void onActionTriggered({
      required String messageId,
      required MessageAction action,
    }) async {
      final notifier = ref.read(chatProvider.notifier);
      switch (action) {
        case MessageAction.delete:
          final confirmed = await showDeleteDialog();
          if (!confirmed) return;
          notifier.deleteMessage(messageId);
        case MessageAction.edit:
          editingMessageId.value = messageId;
        case MessageAction.copy:
          final messageText = messages
              ?.firstWhere((message) => message.id == messageId)
              .text;
          if (messageText == null) return;
          Clipboard.setData(ClipboardData(text: messageText));
      }
    }

    void onChange() {
      ref.read(chatProvider.notifier).onTextChanged();
    }

    void onSend(String text) {
      if (text.trim().isEmpty) return;
      ref.read(chatProvider.notifier).sendMessage(text);
    }

    void onEditClose() {
      editingMessageId.value = '';
    }

    void onEditSaved(String newText) {
      if (newText.trim().isEmpty) return;
      ref
          .read(chatProvider.notifier)
          .editMessage(editingMessageId.value, newText);
      editingMessageId.value = '';
    }

    return Scaffold(
      appBar: AppBar(
        title: !isOnline
            ? const Text('Offline')
            : isTyping
            ? const Text('Typing...')
            : const Text('Online'),
        actions: [
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => const LogoutDialog(),
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: messages == null
                ? Center(
                    child: isLoadingMessages
                        ? CircularProgressIndicator()
                        : Column(
                            children: [
                              Text('Something went wrong loading messages'),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: () {
                                  ref.invalidate(chatProvider);
                                },
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                  )
                : ListView.builder(
                    reverse: true,
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final message = messages[index];
                      return ChatBubble(
                        message: message,
                        onActionTriggered: onActionTriggered,
                      );
                    },
                  ),
          ),
          MessageComposer(
            onSend: onSend,
            editingMessageText: editingMessageText,
            onEditSaved: onEditSaved,
            onEditClosed: onEditClose,
            onChange: onChange,
          ),
        ],
      ),
    );
  }
}

