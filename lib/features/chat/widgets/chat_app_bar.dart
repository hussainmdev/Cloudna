import 'package:cloudna/core/widgets/logout_dialog.dart';
import 'package:cloudna/features/chat/widgets/online_indicator.dart';
import 'package:material_ui/material_ui.dart';

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ChatAppBar({super.key, required this.isOnline});

  final bool isOnline;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AppBar(
      backgroundColor: isDark
          ? scheme.surfaceContainer.withValues(alpha: 0.8)
          : scheme.surfaceContainer.withValues(alpha: 0.45),
      foregroundColor: scheme.onSurface,
      leading: OnlineIndicator(isOnline: isOnline),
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
    );
  }
}
