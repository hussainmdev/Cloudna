import 'package:cloudna/core/enums/app_text_direction.dart';
import 'package:cloudna/core/utils/bidi_util.dart';
import 'package:cloudna/features/chat/enums/composer_mode.dart';
import 'package:cloudna/features/chat/providers/composer_state_provider.dart';
import 'package:cloudna/features/chat/widgets/composer_banner.dart';
import 'package:cloudna/features/chat/widgets/picked_image_preview.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class MessageComposer extends HookConsumerWidget {
  const MessageComposer({
    super.key,
    required this.onSend,
    required this.onEditSaved,
    required this.onChange,
  });

  final void Function(String, XFile?, String?) onSend;
  final void Function(String newText, String messageId) onEditSaved;
  final void Function() onChange;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fieldController = useTextEditingController();
    final focusNode = useFocusNode();
    ref.listen(composerStateProvider, (previous, current) {
      if (current.mode != ComposerMode.none) {
        focusNode.unfocus();
        focusNode.requestFocus();
        if (current.mode == .replying) {
          return;
        }
        fieldController.text = current.attachedMessage?.text ?? '';
        fieldController.selection = TextSelection.fromPosition(
          TextPosition(offset: fieldController.text.length),
        );
      }
    });

    final textDirection = useState<TextDirection?>(null);
    void checkDirection(String text) {
      final direction = BidiUtil.detectFirstStrongDirection(text);
      if (direction != AppTextDirection.neutral) {
        final currentDirection = switch (textDirection.value) {
          TextDirection.rtl => AppTextDirection.rtl,
          TextDirection.ltr => AppTextDirection.ltr,
          _ => AppTextDirection.neutral,
        };
        if (currentDirection == direction) return;
        textDirection.value = direction == AppTextDirection.rtl
            ? TextDirection.rtl
            : TextDirection.ltr;
      } else {
        textDirection.value = null;
      }
    }

    Future<void> onPickImage() async {
      final imagePicker = ImagePicker();
      final image = await imagePicker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        ref.read(composerStateProvider.notifier).attachImage(image);
      }
    }

    final state = ref.watch(composerStateProvider);
    final mode = state.mode;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainer.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFF779468),
                  width: 1.2,
                ),
              ),
              child: Column(
                children: [
                  const ComposerBanner(),
                  TextField(
                    minLines: 1,
                    maxLines: 3,
                    controller: fieldController,
                    focusNode: focusNode,
                    textDirection: textDirection.value,
                    onChanged: (text) {
                      checkDirection(text);
                      onChange();
                    },
                    keyboardType: TextInputType.multiline,
                    decoration: InputDecoration(
                      hintText: 'Type a message',
                      hintStyle: const TextStyle(color: Color(0xFF5E785F)),
                      border: InputBorder.none,
                      suffixIcon: IconButton(
                        onPressed: mode == .editing ? null : onPickImage,
                        icon: const Icon(Icons.image, color: Color(0xFF5E785F)),
                      ),
                      prefixIcon: state.attachedImage != null
                          ? PickedImagePreview(
                              imagePath: state.attachedImage!.path,
                              removeImage: () {
                                ref
                                    .read(composerStateProvider.notifier)
                                    .removeImage();
                              },
                            )
                          : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton.filled(
            style: IconButton.styleFrom(
              backgroundColor: const Color(0xFF6E8B66),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            icon: mode == ComposerMode.editing
                ? const Icon(Icons.check_circle, size: 24)
                : const Icon(Icons.send),
            onPressed: () {
              if (mode == ComposerMode.editing) {
                onEditSaved(fieldController.text, state.attachedMessage!.id);
              } else {
                onSend(
                  fieldController.text,
                  state.attachedImage,
                  state.attachedMessage?.id,
                );
              }
              ref.read(composerStateProvider.notifier).reset();
              fieldController.clear();
            },
          ),
        ],
      ),
    );
  }
}
