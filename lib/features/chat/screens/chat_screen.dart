import 'package:cloudna/core/widgets/logout_dialog.dart';
import 'package:cloudna/features/chat/enums/message_action.dart';
import 'package:cloudna/features/chat/models/message.dart';
import 'package:cloudna/features/chat/providers/chat_realtime_provider.dart';
import 'package:cloudna/features/chat/providers/composer_state_provider.dart';
import 'package:cloudna/features/chat/widgets/chat_bubble.dart';
import 'package:cloudna/features/chat/widgets/message_composer.dart';
import 'package:cloudna/features/chat/widgets/online_indicator.dart';
import 'package:cloudna/features/chat/widgets/typing_indicator.dart';
import 'package:cross_file/cross_file.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:cloudna/features/chat/providers/chat_notifier_provider.dart';

class ChatScreen extends HookConsumerWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final isLoadingMore = useState(false);
    final hasMore = useState(true);
    useEffect(() {
      void onScroll() {
        if (!scrollController.hasClients ||
            isLoadingMore.value ||
            !hasMore.value) {
          return;
        }
        const threshold = 200.0;
        final currentScroll = scrollController.position.pixels;
        final maxScroll = scrollController.position.maxScrollExtent;
        if (maxScroll - currentScroll <= threshold) {
          isLoadingMore.value = true;
          ref.read(chatProvider.notifier).loadMore().then((canLoadMore) {
            hasMore.value = canLoadMore;
            isLoadingMore.value = false;
          });
        }
      }

      scrollController.addListener(onScroll);
      return () => scrollController.removeListener(onScroll);
    }, [scrollController]);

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
      required Message message,
      required MessageAction action,
    }) async {
      switch (action) {
        case MessageAction.delete:
          final confirmed = await showDeleteDialog();
          if (!confirmed) return;
          ref.read(chatProvider.notifier).deleteMessage(message.id);
        case MessageAction.edit:
          ref.read(composerStateProvider.notifier).startEditing(message);
        case MessageAction.copy:
          final messageText = messages
              ?.firstWhere((m) => m.id == message.id)
              .text;
          if (messageText == null) return;
          Clipboard.setData(ClipboardData(text: messageText));
      }
    }

    void onChange() {
      ref.read(chatProvider.notifier).onTextChanged();
    }

    void onSend(String? text, XFile? pickedImage) {
      final trimmedText = text?.trim();
      if ((trimmedText == null || trimmedText.isEmpty) && pickedImage == null)
        return;
      ref.read(chatProvider.notifier).sendMessage(trimmedText, pickedImage);
    }

    void onEditSaved(String newText, String messageId) {
      if (newText.trim().isEmpty) return;
      ref.read(chatProvider.notifier).editMessage(messageId, newText);
    }

    return Scaffold(
      appBar: AppBar(
        leading: OnlineIndicator(isOnline: isOnline),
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
        crossAxisAlignment: .stretch,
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
                    controller: scrollController,
                    scrollCacheExtent: const ScrollCacheExtent.pixels(1000),
                    itemCount: messages.length + (isLoadingMore.value ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == messages.length) {
                        return const Center(
                          child: SizedBox(
                            width: 40,
                            height: 40,
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: CircularProgressIndicator(),
                            ),
                          ),
                        );
                      }
                      final message = messages[index];
                      return ChatBubble(
                        message: message,
                        onActionTriggered: onActionTriggered,
                        onResend: (String id) {},
                      );
                    },
                  ),
          ),
          Row(
            children: [
              AnimatedSize(
                duration: const Duration(milliseconds: 200),
                alignment: .bottomStart,
                child: isTyping ? TypingIndicator() : const SizedBox.shrink(),
              ),
            ],
          ),
          MessageComposer(
            onSend: onSend,
            onEditSaved: onEditSaved,
            onChange: onChange,
          ),
        ],
      ),
    );
  }
}
