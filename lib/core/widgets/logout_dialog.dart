import 'package:cloudna/core/auth/providers/auth_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LogoutDialog extends ConsumerWidget {
  const LogoutDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AlertDialog(
      title: const Text('Log out'),
      content: const Text('Are you sure you want to log out?'),
      actions: [
        TextButton(
          onPressed: () {
            context.pop();
          },

          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            ref.read(authControllerProvider.notifier).logOut();
          },
          child: const Text('Log out'),
        ),
      ],
    );
  }
}
