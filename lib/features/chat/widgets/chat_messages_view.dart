import 'package:cloudna/features/chat/enums/message_action.dart';
import 'package:cloudna/features/chat/models/message.dart';
import 'package:cloudna/features/chat/widgets/chat_bubble.dart';
import 'package:material_ui/material_ui.dart';

typedef ChatMessageActionCallback =
    void Function({
      required Message message,
      required MessageAction action,
    });

class ChatMessagesView extends StatelessWidget {
  const ChatMessagesView({
    super.key,
    required this.messages,
    required this.isLoadingMessages,
    required this.scrollController,
    required this.centerKey,
    required this.newerMessages,
    required this.olderMessages,
    required this.isLoadingOlder,
    required this.isLoadingNewer,
    required this.showReturnButton,
    required this.highlightJumpedTo,
    required this.jumpedToMessageId,
    required this.messagesKeys,
    required this.onActionTriggered,
    required this.jumpToMessage,
    required this.onRetry,
    required this.returnToLive,
  });

  final List<Message>? messages;
  final bool isLoadingMessages;
  final ScrollController scrollController;
  final ValueKey<String> centerKey;
  /// Messages below the split, nearest to it (oldest) first.
  final List<Message> newerMessages;

  /// Messages from the split upwards, newest first.
  final List<Message> olderMessages;
  final bool isLoadingOlder;
  final bool isLoadingNewer;
  final bool showReturnButton;
  final bool highlightJumpedTo;
  final String? jumpedToMessageId;
  final Map<String, GlobalKey> messagesKeys;
  final ChatMessageActionCallback onActionTriggered;
  final void Function(String messageId) jumpToMessage;
  final VoidCallback onRetry;
  final VoidCallback returnToLive;

  @override
  Widget build(BuildContext context) {
    if (messages == null) {
      return Center(
        child: isLoadingMessages
            ? CircularProgressIndicator()
            : Column(
                children: [
                  Text('Something went wrong loading messages'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: onRetry,
                    child: const Text('Retry'),
                  ),
                ],
              ),
      );
    }

    return Stack(
      children: [
        CustomScrollView(
          reverse: true,
          controller: scrollController,
          center: centerKey,
          slivers: [
            // Before the center: laid out downwards from the split.
            _messagesSliver(newerMessages, isLoading: isLoadingNewer),
            // The center: laid out upwards from the split.
            _messagesSliver(
              olderMessages,
              isLoading: isLoadingOlder,
              key: centerKey,
            ),
          ],
        ),
        if (showReturnButton)
          Positioned(
            bottom: 20,
            right: 20,
            child: IconButton(
              onPressed: returnToLive,
              icon: Icon(Icons.arrow_downward),
            ),
          ),
      ],
    );
  }

  /// [messages] in building order, with a spinner at the far end.
  Widget _messagesSliver(
    List<Message> messages, {
    required bool isLoading,
    Key? key,
  }) {
    return SliverList(
      key: key,
      delegate: SliverChildBuilderDelegate((context, index) {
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
        final bubbleKey = messagesKeys.putIfAbsent(
          message.id,
          () => GlobalKey(),
        );
        return KeyedSubtree(
          key: ValueKey(message.id),
          child: ChatBubble(
            key: bubbleKey,
            message: message,
            onActionTriggered: onActionTriggered,
            jumpTo: jumpToMessage,
            isHighlighted:
                highlightJumpedTo && jumpedToMessageId == message.id,
            onResend: (String id) {},
          ),
        );
      }, childCount: messages.length + (isLoading ? 1 : 0)),
    );
  }
}
