import 'package:cloudna/core/enums/app_text_direction.dart';
import 'package:cloudna/core/utils/bidi_util.dart';
import 'package:cloudna/features/chat/enums/message_action.dart';
import 'package:cloudna/features/chat/models/message.dart';
import 'package:cloudna/features/chat/widgets/attachment.dart';
import 'package:cloudna/features/chat/widgets/bubble_info.dart';
import 'package:cloudna/features/chat/widgets/quoted_message.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({
    super.key,
    required this.message,
    required this.onActionTriggered,
    required this.onResend,
    required this.jumpTo,
    required this.isHighlighted,
  });

  final Message message;
  final void Function({required Message message, required MessageAction action})
  onActionTriggered;
  final void Function(String id) onResend;
  final void Function(String id) jumpTo;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    final hasFile = message.attachment != null;
    final width = MediaQuery.sizeOf(context).width;
    void showActionDialog() {
      showDialog(
        context: context,
        requestFocus: false,
        builder: (ctx) => SimpleDialog(
          title: const Text('Select Action'),
          children: List.generate(MessageAction.values.length, (index) {
            final action = MessageAction.values[index];
            return SimpleDialogOption(
              onPressed: () {
                context.pop();
                onActionTriggered(message: message, action: action);
              },
              child: Text(action.name),
            );
          }),
        ),
      );
    }

    final textDirection = BidiUtil.detectFirstStrongDirection(
      message.text ?? '',
    );
    final textDirectionValue = switch (textDirection) {
      AppTextDirection.ltr => TextDirection.ltr,
      AppTextDirection.rtl => TextDirection.rtl,
      AppTextDirection.neutral => null,
    };

    final bubbleBorder = const Color(0xFF758D68);
    final incomingBubble = Theme.of(context).colorScheme.surfaceContainer;
    final incomingText = Theme.of(context).colorScheme.onSurface;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: isHighlighted ? const Color(0xFFE7F0D7) : null,
      ),
      child: Row(
        mainAxisAlignment: message.isMine
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: width * 0.7),
            child: IntrinsicWidth(
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  color: message.isMine
                      ? Theme.of(context).colorScheme.primary
                      : incomingBubble,
                  border: message.isMine
                      ? null
                      : Border.all(color: bubbleBorder, width: 1.2),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: .stretch,
                  children: [
                    if (message.repliedTo != null)
                      GestureDetector(
                        onTap: () => jumpTo(message.repliedTo!.id),
                        child: QuotedMessage(
                          text: message.repliedTo!.text ?? "",
                          messageId: message.repliedTo!.id,
                          isMine: message.repliedTo!.isMine,
                          hasAttachment: hasFile,
                        ),
                      ),
                    if (hasFile)
                      Stack(
                        children: [
                          Attachment(attachment: message.attachment!),
                          if (message.text == null || message.text!.isEmpty)
                            Positioned(
                              bottom: 4,
                              right: 4,
                              child: BubbleInfo(message: message, onImage: true),
                            ),
                        ],
                      ),
                    if (message.text != null && message.text!.isNotEmpty)
                      GestureDetector(
                        behavior: .translucent,
                        onTap: showActionDialog,
                        child: SizedBox(
                          child: Wrap(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  message.text!,
                                  textDirection: textDirectionValue,
                                  style: TextStyle(
                                    color: message.isMine
                                        ? Theme.of(context).colorScheme.onPrimary
                                        : incomingText,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              BubbleInfo(message: message),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
