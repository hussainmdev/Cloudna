import 'package:cloudna/features/chat/enums/composer_mode.dart';
import 'package:cloudna/features/chat/providers/composer_state_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ComposerBanner extends ConsumerWidget {
  const ComposerBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(composerStateProvider);
    final mode = state.mode;
    return mode == ComposerMode.none
        ? const SizedBox.shrink()
        : Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                if (mode == ComposerMode.editing)
                  Text('Editing Message')
                else if (mode == ComposerMode.replying)
                  Text('Replying to Message'),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    ref.read(composerStateProvider.notifier).resetMode();
                  },
                  icon: Icon(Icons.close),
                ),
              ],
            ),
          );
  }
}
