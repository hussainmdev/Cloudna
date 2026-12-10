import 'package:cloudna/features/chat/enums/message_action.dart';
import 'package:cloudna/features/chat/models/message.dart';

import 'package:cloudna/features/chat/providers/chat_realtime_provider.dart';
import 'package:cloudna/features/chat/providers/composer_state_provider.dart';
import 'package:cloudna/features/chat/widgets/chat_app_bar.dart';
import 'package:cloudna/features/chat/widgets/chat_messages_view.dart';
import 'package:cloudna/features/chat/widgets/message_composer.dart';
import 'package:cloudna/features/chat/widgets/chat_typing_row.dart';
import 'package:cross_file/cross_file.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:cloudna/features/chat/providers/chat_notifier_provider.dart';
import 'package:cloudna/features/chat/states/chat_notifier_state.dart';

class ChatScreen extends HookConsumerWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ScrollController scrollController = useScrollController();
    final messagesKeys = useRef(<String, GlobalKey>{});
    // Where the list is split after a jump or once scrolled up: messages newer
    // than this grow downwards from the split and the rest grow upwards, so
    // adding to either end doesn't move what is on screen. Null means a plain
    // bottom-up list.
    final anchorTime = useRef<DateTime?>(null);
    final lastNewestTime = useRef<DateTime?>(null);
    final layoutVersion = useState(0);

    // Far enough from the newest message to offer a way back down.
    final isScrolledUp = useState(false);

    void setAnchor(DateTime? time) {
      anchorTime.value = time;
      layoutVersion.value++;
    }

    /// Show the newest messages as a plain list again.
    void resetToBottom() {
      setAnchor(null);
      if (scrollController.hasClients) scrollController.jumpTo(0);
    }

    /// Load the next page when the view is close to either end.
    void checkPaging() {
      if (!context.mounted || !scrollController.hasClients) return;
      final position = scrollController.position;
      if (!position.hasContentDimensions) return;
      final ui = ref.read(chatProvider).value?.ui;
      if (ui == null) return;

      const threshold = 200.0;
      // minScrollExtent is the newest end; it is negative after a jump.
      final toNewest = position.pixels - position.minScrollExtent;
      final toOldest = position.maxScrollExtent - position.pixels;
      final notifier = ref.read(chatProvider.notifier);

      if (toOldest <= threshold && ui.hasOlder && !ui.isLoadingOlder) {
        notifier.loadOlderMessages();
      }
      if (toNewest <= threshold &&
          ui.detachedMode &&
          ui.hasNewer &&
          !ui.isLoadingNewer) {
        notifier.loadNewerMessages();
      }
    }

    void checkScrolledUp() {
      if (!context.mounted || !scrollController.hasClients) return;
      final position = scrollController.position;
      if (!position.hasContentDimensions) return;
      isScrolledUp.value = position.pixels - position.minScrollExtent > 200;
    }

    /// Once the user reaches the live bottom after a jump, drop the split so
    /// that incoming messages are followed again. Looks the same on screen.
    void releaseAnchorAtBottom() {
      bool atLiveBottom() {
        if (!context.mounted || !scrollController.hasClients) return false;
        final position = scrollController.position;
        return anchorTime.value != null &&
            ref.read(chatProvider).value?.ui.detachedMode == false &&
            position.pixels <= position.minScrollExtent + 1;
      }

      if (!atLiveBottom()) return;
      // Check again after layout: the extents may be out of date.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (atLiveBottom()) resetToBottom();
      });
    }

    useEffect(() {
      void onScroll() {
        checkPaging();
        checkScrolledUp();
        releaseAnchorAtBottom();
      }

      scrollController.addListener(onScroll);
      return () => scrollController.removeListener(onScroll);
    }, [scrollController]);

    final isLoadingOlder = ref.watch(
      chatProvider.select((state) => state.value?.ui.isLoadingOlder ?? false),
    );
    final isLoadingNewer = ref.watch(
      chatProvider.select((state) => state.value?.ui.isLoadingNewer ?? false),
    );

    final chatUI = ref.watch(chatProvider).value;
    final messages = chatUI?.messages ?? [];
    final isLoadingMessages = ref.watch(chatProvider).isLoading;
    final notifierUI = chatUI?.ui ?? const ChatNotifierState();
    final detachedMode = notifierUI.detachedMode;
    final jumpedToMessageId = notifierUI.jumpedToMessageId;
    final highlightJumpedTo = notifierUI.highlightJumpedTo;

    // Content can change under the view without any scroll event.
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        checkPaging();
        checkScrolledUp();
      });
      return null;
    }, [messages.length, detachedMode, layoutVersion.value]);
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
              .firstWhere((m) => m.id == message.id)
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
      resetToBottom();
    }

    void onEditSaved(String newText, String messageId) {
      if (newText.trim().isEmpty) return;
      ref.read(chatProvider.notifier).editMessage(messageId, newText);
    }

    /// Flash the highlight of [messageId] for 1.5 seconds.
    void highlight(String messageId) {
      final notifier = ref.read(chatProvider.notifier);
      notifier.setHighlightJumpedTo(true);
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (!context.mounted) return;
        // Only clear if still referencing the same message (avoid race)
        final currentJumpedId = ref
            .read(chatProvider)
            .value
            ?.ui
            .jumpedToMessageId;
        if (currentJumpedId == messageId) {
          notifier.setHighlightJumpedTo(false);
        }
      });
    }

    /// Scroll the loaded message [messageId] to the middle of the screen.
    void reveal(String messageId) {
      final target = ref
          .read(chatProvider)
          .value
          ?.messages
          .where((m) => m.id == messageId)
          .firstOrNull;
      if (target == null) return;

      // A bubble that isn't built can't be scrolled to. Splitting the list
      // at it makes it the one at scroll offset 0.
      if (messagesKeys.value[messageId]?.currentContext == null) {
        setAnchor(target.sortTime);
        if (scrollController.hasClients) scrollController.jumpTo(0);
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        final bubble = messagesKeys.value[messageId]?.currentContext;
        if (bubble == null) return;
        Scrollable.ensureVisible(
          bubble,
          alignment: 0.5,
          duration: const Duration(milliseconds: 300),
        );
        highlight(messageId);
      });
      WidgetsBinding.instance.ensureVisualUpdate();
    }

    /// Jump to the quoted message identified by [messageId], loading the
    /// history around it first if needed. If it can't be loaded (deleted or
    /// offline), a notice is shown and the messages stay as they are.
    void jumpToMessage(String messageId) async {
      final notifier = ref.read(chatProvider.notifier);
      notifier.setJumpedToMessageId(messageId);

      final loadedMessages = ref.read(chatProvider).value?.messages ?? [];
      if (!loadedMessages.any((m) => m.id == messageId)) {
        final loaded = await notifier.loadAround(messageId);
        if (!context.mounted) return;
        if (!loaded) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(content: Text("Couldn't load that message")),
            );
          return;
        }
      }
      // The user may have jumped or returned to live in the meantime.
      if (ref.read(chatProvider).value?.ui.jumpedToMessageId != messageId) {
        return;
      }
      reveal(messageId);
    }

    /// Go to the newest message, from old history or just from further up.
    void goToNewest() {
      // Old history is replaced, so there is no way down to scroll along.
      if (detachedMode) {
        ref.read(chatProvider.notifier).returnToLive();
        resetToBottom();
        return;
      }
      if (!scrollController.hasClients) return;
      final position = scrollController.position;
      // Skip most of a long way, so only the last screen is animated.
      final distance = (position.pixels - position.minScrollExtent).clamp(
        0.0,
        position.viewportDimension,
      );
      setAnchor(null);
      scrollController.jumpTo(distance);
      scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }

    // The screen can be rebuilt while the notifier still holds old history.
    if (detachedMode && anchorTime.value == null && messages.isNotEmpty) {
      anchorTime.value = messages.first.sortTime;
    }

    // Scrolled up: split at what was newest, so arrivals land below the view.
    if (anchorTime.value == null &&
        scrollController.hasClients &&
        scrollController.offset > 1) {
      anchorTime.value = lastNewestTime.value;
    }
    lastNewestTime.value = messages.firstOrNull?.sortTime;

    // Messages are newest first.
    final anchor = anchorTime.value;
    var split = anchor == null
        ? 0
        : messages.indexWhere((m) => !m.sortTime.isAfter(anchor));
    if (split == -1) split = messages.length;
    // Nearest to the split first, as the sliver below it is built that way.
    final newerMessages = messages.sublist(0, split).reversed.toList();
    final olderMessages = messages.sublist(split);

    const centerKey = ValueKey('center');

    return Scaffold(
      appBar: ChatAppBar(isOnline: isOnline),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              Theme.of(context).brightness == Brightness.dark
                  ? 'assets/images/dark_wallpaper.jpg'
                  : 'assets/images/light_wallpaper.jpg',
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: Theme.of(context).brightness == Brightness.dark
              ? Theme.of(context).colorScheme.surface.withValues(alpha: 0.30)
              : Colors.transparent,
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              Expanded(
                child: ChatMessagesView(
                  messages: messages,
                  isLoadingMessages: isLoadingMessages,
                  scrollController: scrollController,
                  centerKey: centerKey,
                  newerMessages: newerMessages,
                  olderMessages: olderMessages,
                  isLoadingOlder: isLoadingOlder,
                  isLoadingNewer: isLoadingNewer,
                  showReturnButton: detachedMode || isScrolledUp.value,
                  highlightJumpedTo: highlightJumpedTo,
                  jumpedToMessageId: jumpedToMessageId,
                  messagesKeys: messagesKeys.value,
                  onActionTriggered: onActionTriggered,
                  jumpToMessage: jumpToMessage,
                  onRetry: () => ref.invalidate(chatProvider),
                  returnToLive: goToNewest,
                ),
              ),
              ChatTypingRow(isTyping: isTyping),
              MessageComposer(
                onSend: onSend,
                onEditSaved: onEditSaved,
                onChange: onChange,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
