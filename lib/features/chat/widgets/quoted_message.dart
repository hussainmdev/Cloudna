import 'package:cloudna/core/enums/app_text_direction.dart';
import 'package:cloudna/core/utils/bidi_util.dart';
import 'package:material_ui/material_ui.dart';

class QuotedMessage extends StatelessWidget {
  const QuotedMessage({
    super.key,
    required this.text,
    required this.messageId,
    required this.isMine,
    required this.hasAttachment,

  });

  final String text;
  final String messageId;
  final bool hasAttachment;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isRtl =
        BidiUtil.detectFirstStrongDirection(text) == AppTextDirection.rtl;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isMine
            ? const Color(0xFFE8F1DD)
            : const Color(0xFFF1E7D9),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isMine ? colors.primary : const Color(0xFF7D906E),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 40,
            color: isMine ? colors.primary : const Color(0xFF5D785B),
          ),
          const SizedBox(width: 8),
          if (hasAttachment)
            const Icon(Icons.attachment, size: 16, color: Color(0xFF385C46)),
          Expanded(
            child: Text(
              text,
              overflow: .ellipsis,
              textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
              style: const TextStyle(color: Color(0xFF2B4334)),
            ),
          ),
        ],
      ),
    );
  }
}
