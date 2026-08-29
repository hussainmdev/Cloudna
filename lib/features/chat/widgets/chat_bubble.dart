import 'package:cloudna/features/chat/models/message.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.message});

  final Message message;

  String formatTime(DateTime utcDateTime, bool is24) {
    final DateTime localDateTime = utcDateTime.toLocal();
    final pattern = is24 ? 'HH:mm' : 'hh:mm a';
    return DateFormat(pattern).format(localDateTime);
  }

  @override
  Widget build(BuildContext context) {
    final is24 = MediaQuery.alwaysUse24HourFormatOf(context);
    final width = MediaQuery.sizeOf(context).width;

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
    );
  }
}
