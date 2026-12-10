import 'package:cloudna/features/chat/widgets/typing_indicator.dart';
import 'package:material_ui/material_ui.dart';

class ChatTypingRow extends StatelessWidget {
  const ChatTypingRow({super.key, required this.isTyping});

  final bool isTyping;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          alignment: .bottomStart,
          child: isTyping ? TypingIndicator() : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
