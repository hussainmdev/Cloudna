import 'package:cloudna/core/widgets/logout_dialog.dart';
import 'package:cloudna/features/chat/models/message.dart';
import 'package:cloudna/features/chat/providers/chat_realtime_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:cloudna/features/chat/providers/chat_notifier_provider.dart';

class ChatScreen extends HookConsumerWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textController = useTextEditingController();
    final isOnline = ref.watch(
      chatRealtimeProvider.select(
        (state) => state.value?.isPartnerOnline ?? false,
      ),
    );
    final isTyping = ref.watch(
      chatRealtimeProvider.select(
        (state) => state.value?.isPartnerTyping ?? false,
      ),
    );
    return Scaffold(
      appBar: AppBar(
        title: !isOnline
            ? const Text('Offline')
            : isTyping
            ? const Text('Typing...')
            : const Text('Online'),
        actions: [
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => const LogoutDialog(),
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ref
                .watch(chatProvider)
                .when(
                  data: (messages) => ListView.builder(
                    reverse: true,
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final message = messages[index];
                      return ChatBubble(message: message);
                    },
                  ),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (error, stack) => Center(child: Text('Error: $error')),
                ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    minLines: 1,
                    maxLines: 3,
                    controller: textController,
                    onChanged: (_){
                      ref.read(chatProvider.notifier).onTextChanged();
                    },
                    keyboardType: TextInputType.multiline,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Theme.of(context).colorScheme.surfaceDim,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      hintText: 'Type a message',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    final text = textController.text;
                    if (text.isNotEmpty) {
                      ref.read(chatProvider.notifier).sendMessage(text);
                      textController.clear();
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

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
