import 'package:cloudna/core/enums/app_text_direction.dart';
import 'package:cloudna/core/utils/bidi_util.dart';
import 'package:cloudna/features/chat/enums/message_action.dart';
import 'package:cloudna/features/chat/models/message.dart';
import 'package:cloudna/features/chat/widgets/attachment.dart';
import 'package:cloudna/features/chat/widgets/bubble_info.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;

class ChatBubble extends StatelessWidget {
  const ChatBubble({
    super.key,
    required this.message,
    required this.onActionTriggered,
    required this.onResend,
  });

  final Message message;
  final void Function({required Message message, required MessageAction action})
  onActionTriggered;
  final void Function(String id) onResend;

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

    final textDirection = BidiUtil.detectFirstStrongDirection(message.text ?? '');
    final textDirectionValue = switch (textDirection) {
      AppTextDirection.ltr => TextDirection.ltr,
      AppTextDirection.rtl => TextDirection.rtl,
      AppTextDirection.neutral => null,
    };

    return Row(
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
                    : Theme.of(context).colorScheme.surfaceContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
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
                                      ? Colors.white
                                      : Colors.black,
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
    );
  }
}
