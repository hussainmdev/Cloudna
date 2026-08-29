import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class MessageComposer extends HookWidget {
  const MessageComposer({
    super.key,
    required this.onSend,
    required this.onEditSaved,
    required this.onEditClosed,
    required this.onChange,
    this.editingMessageText,
  });

  final String? editingMessageText;
  final void Function(String) onSend;
  final void Function(String) onEditSaved;
  final void Function() onEditClosed;
  final void Function() onChange;

  @override
  Widget build(BuildContext context) {
    final fieldController = useTextEditingController();
    final focusNode = useFocusNode();
    final isEditing = editingMessageText != null;
    if (isEditing) {
      fieldController.text = editingMessageText!;
      if (!focusNode.hasFocus) {
        focusNode.requestFocus();
      }
    }
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: .end,
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceDim,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  if (isEditing)
                    Row(
                      children: [
                        const Icon(Icons.edit),
                        const SizedBox(width: 8),
                        Text('Editing message'),
                        const Spacer(),
                        IconButton(
                          onPressed: () {
                            fieldController.clear();
                            onEditClosed();
                          },
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                  TextField(
                    minLines: 1,
                    maxLines: 3,
                    controller: fieldController,
                    focusNode: focusNode,
                    onChanged: (_) {
                      onChange();
                    },
                    keyboardType: TextInputType.multiline,
                    decoration: InputDecoration(
                      hintText: 'Type a message',
                      border: InputBorder.none,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: isEditing
                ? const Icon(Icons.check_circle, size: 24)
                : const Icon(Icons.send),
            onPressed: () {
              if (isEditing) {
                onEditSaved(fieldController.text);
              } else {
                onSend(fieldController.text);
              }
              fieldController.clear();
            },
          ),
        ],
      ),
    );
  }
}
