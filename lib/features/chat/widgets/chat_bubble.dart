import 'package:cloudna/features/chat/models/message.dart';
import 'package:cloudna/features/chat/providers/chat_notifier_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class ChatBubble extends ConsumerWidget {
  const ChatBubble({super.key, required this.message});

  final Message message;

  String formatTime(DateTime utcDateTime, bool is24) {
    final DateTime localDateTime = utcDateTime.toLocal();
    final pattern = is24 ? 'HH:mm' : 'hh:mm a';
    return DateFormat(pattern).format(localDateTime);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final is24 = MediaQuery.alwaysUse24HourFormatOf(context);
    final width = MediaQuery.sizeOf(context).width;

    void showDeleteDialog() {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Delete Message'),
          content: const Text('Are you sure you want to delete this message?'),
          actions: [
            TextButton(
              onPressed: () {
                context.pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                context.pop();
                ref.read(chatProvider.notifier).deleteMessage(message.id);
              },
              child: const Text('Delete'),
            ),
          ],
        ),
      );
    }

    void showMessageActionsDialog() {
      showDialog(
        context: context,
        builder: (ctx) => SimpleDialog(
          title: const Text('Actions'),
          children: [
            SimpleDialogOption(
              onPressed: () {
                context.pop();
                showDeleteDialog();
              },
              child: const Text('Delete'),
            ),
            SimpleDialogOption(
              onPressed: () {
                Navigator.of(ctx).pop();
                Clipboard.setData(ClipboardData(text: message.text));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Message copied to clipboard')),
                );
              },
              child: const Text('Copy'),
            ),
          ],
        ),
      );
    }

    return InkWell(
      onLongPress: () {
        showMessageActionsDialog();
      },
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
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: message.isMine
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Wrap(
                  children: [
                    Text(
                      message.text,
                      style: TextStyle(
                        color: message.isMine ? Colors.white : Colors.black,
                      ),
                    ),

                    Align(
                      alignment: Alignment.bottomRight,
                      child: Row(
                        mainAxisSize: .min,
                        children: [
                          Text(
                            formatTime(message.timestamp, is24),
                            style: TextStyle(
                              color: message.isMine
                                  ? Colors.white70
                                  : Colors.black54,
                              fontSize: 10,
                            ),
                          ),
                          if (message.isSending)
                            const SizedBox(
                              width: 12,
                              height: 12,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white70,
                                ),
                              ),
                            ),
                        ],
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
