import 'package:cloudna/features/chat/enums/message_status.dart';
import 'package:cloudna/features/chat/models/message.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

class BubbleInfo extends StatelessWidget {
  const BubbleInfo({super.key, required this.message, this.onImage = false});

  final Message message;
  final bool onImage;

  String formatTime(DateTime utcDateTime, bool is24) {
    final DateTime localDateTime = utcDateTime.toLocal();
    final pattern = is24 ? 'HH:mm' : 'hh:mm a';
    return DateFormat(pattern).format(localDateTime);
  }

  @override
  Widget build(BuildContext context) {
    final statusIcon = switch (message.status) {
      MessageStatus.sent => null,
      MessageStatus.sending => const CircularProgressIndicator(),
      MessageStatus.failed => Icon(Icons.error, color: Colors.red, size: 12),
    };
    final is24 = MediaQuery.alwaysUse24HourFormatOf(context);
    final textColor = onImage
        ? Colors.white
        : message.isMine
            ? Colors.white
            : const Color(0xFF2E473C);

    return Align(
      alignment: .bottomRight,
      child: Container(
        padding: onImage
            ? const EdgeInsets.all(4)
            : const EdgeInsets.only(right: 4, bottom: 4),
        decoration: BoxDecoration(
          color: onImage ? Colors.black26 : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: .min,
          children: [
            Text(
              formatTime(message.timestamp, is24),
              style: TextStyle(
                fontSize: 10,
                color: textColor,
              ),
            ),
            if (message.lastEditedAt != null)
              Text(
                ' (edited)',
                style: TextStyle(
                  fontSize: 10,
                  color: textColor,
                ),
              ),
            if (statusIcon != null) ...[
              const SizedBox(width: 4),
              SizedBox(width: 12, height: 12, child: statusIcon),
            ],
          ],
        ),
      ),
    );
  }
}
