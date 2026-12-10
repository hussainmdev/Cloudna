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
import 'package:material_ui/material_ui.dart';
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
    final isLoadingOlder = useState(false);
    final isLoadingNewer = useState(false);
    final hasOlder = useState(true);
    final hasNewer = useState(true);
    final detachedMode = useState(false);
    final messagesKeys = useRef(<String, GlobalKey>{});
    final jumpedToMessageId = useState<String?>(null);
    final highlightJumpedTo = useState<bool>(false);
    useEffect(() {
      void onScroll() {
        if (!scrollController.hasClients ||
            isLoadingOlder.value ||
            isLoadingNewer.value) {
          return;
        }
        const threshold = 200.0;
        final currentScroll = scrollController.position.pixels;
        final maxScroll = scrollController.position.maxScrollExtent;
        if (maxScroll - currentScroll <= threshold && hasOlder.value) {
          isLoadingOlder.value = true;
          ref.read(chatProvider.notifier).loadMore(.older).then((canLoadMore) {
            hasOlder.value = canLoadMore;
            isLoadingOlder.value = false;
          });
        } else if (currentScroll <= threshold &&
            detachedMode.value &&
            hasNewer.value) {
          isLoadingNewer.value = true;
          ref.read(chatProvider.notifier).loadMore(.newer).then((canLoadMore) {
            hasNewer.value = canLoadMore;
            isLoadingNewer.value = false;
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
        case MessageAction.reply:
          ref.read(composerStateProvider.notifier).startReplying(message);
      }
    }

    void onChange() {
      ref.read(chatProvider.notifier).onTextChanged();
    }

    void onSend(String? text, XFile? pickedImage, String? repliedTo) {
      final trimmedText = text?.trim();
      if ((trimmedText == null || trimmedText.isEmpty) && pickedImage == null) {
        return;
      }
      ref
          .read(chatProvider.notifier)
          .sendMessage(trimmedText, pickedImage, repliedTo);
    }

    void onEditSaved(String newText, String messageId) {
      if (newText.trim().isEmpty) return;
      ref.read(chatProvider.notifier).editMessage(messageId, newText);
    }

    void jumpToMessage(String messageId) async {
      jumpedToMessageId.value = messageId;
      highlightJumpedTo.value = true;
      final targetContext = messagesKeys.value[messageId]?.currentContext;
      if (targetContext != null) {
        Scrollable.ensureVisible(
          targetContext,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          alignment: 0.5,
        );
      } else {
        detachedMode.value = true;
        await ref.read(chatProvider.notifier).loadAround(messageId);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final newTargetContext =
              messagesKeys.value[messageId]?.currentContext;
          if (newTargetContext != null) {
            Scrollable.ensureVisible(
              newTargetContext,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              alignment: 0.5,
            );
          }
        });
      }

      Future.delayed(const Duration(milliseconds: 1500), () {
        highlightJumpedTo.value = false;
      });
    }

    void returnToLive() {
      jumpedToMessageId.value = null;
      highlightJumpedTo.value = false;
      ref.read(chatProvider.notifier).returnToLive();
      scrollController.jumpTo(0);
      detachedMode.value = false;
    }

    final centerKey = const ValueKey('center');
    final anchorMessageIndex = messages?.indexWhere(
      (message) => message.id == jumpedToMessageId.value,
    );
    late List<Message> olderMessages;
    late List<Message> newerMessages;
    if (anchorMessageIndex == null || anchorMessageIndex == -1) {
      olderMessages = const [];
      newerMessages = messages ?? const [];
    } else {
      olderMessages = messages!.sublist(anchorMessageIndex + 1);
      newerMessages = messages.sublist(0, anchorMessageIndex + 1);
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white.withValues(alpha: 0.24),
        foregroundColor: const Color(0xFF2B4334),
        leading: OnlineIndicator(isOnline: isOnline),
        title: const Text(
          'Happy Birthday My Love',
          style: TextStyle(color: Color(0xFF1B5E20)),
        ),
        centerTitle: true,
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
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/wallpaper.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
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
                  : Stack(
                      children: [
                        CustomScrollView(
                          reverse: true,
                          controller: scrollController,
                          center: centerKey,
                          slivers: [
                            SliverList(
                              key: centerKey,
                              delegate: SliverChildBuilderDelegate((
                                context,
                                index,
                              ) {
                                final message = newerMessages[index];
                                final isHighlighted =
                                    highlightJumpedTo.value &&
                                    jumpedToMessageId.value == message.id;
                                final key = messagesKeys.value.putIfAbsent(
                                  message.id,
                                  () => GlobalKey(),
                                );
                                return KeyedSubtree(
                                  key: ValueKey(message.id),
                                  child: ChatBubble(
                                    key: key,
                                    message: message,
                                    onActionTriggered: onActionTriggered,
                                    jumpTo: jumpToMessage,
                                    isHighlighted: isHighlighted,
                                    onResend: (String id) {},
                                  ),
                                );
                              }, childCount: newerMessages.length),
                            ),
                            SliverList(
                              delegate: SliverChildBuilderDelegate(
                                (context, index) {
                                  if (index == olderMessages.length) {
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
                                  final message = olderMessages[index];
                                  final isHighlighted =
                                      highlightJumpedTo.value &&
                                      jumpedToMessageId.value == message.id;
                                  final key = messagesKeys.value.putIfAbsent(
                                    message.id,
                                    () => GlobalKey(),
                                  );
                                  return KeyedSubtree(
                                    key: ValueKey(message.id),
                                    child: ChatBubble(
                                      key: key,
                                      message: message,
                                      onActionTriggered: onActionTriggered,
                                      jumpTo: jumpToMessage,
                                      isHighlighted: isHighlighted,
                                      onResend: (String id) {},
                                    ),
                                  );
                                },
                                childCount:
                                    olderMessages.length +
                                    (isLoadingOlder.value ? 1 : 0),
                              ),
                            ),
                          ],
                        ),
                        if (detachedMode.value)
                          Positioned(
                            bottom: 20,
                            right: 20,
                            child: IconButton(
                              onPressed: returnToLive,
                              icon: Icon(Icons.arrow_downward),
                            ),
                          ),
                      ],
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
      ),
    );
  }
}
