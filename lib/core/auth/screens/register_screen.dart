import 'package:cloudna/core/auth/providers/auth_controller.dart';
import 'package:cloudna/core/auth/providers/recovery_phrase_provider.dart';
import 'package:cloudna/core/config/routes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cloudna/core/auth/widgets/auth_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RegisterScreen extends ConsumerWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(authControllerProvider, (_, current) {
      current.maybeWhen(
        error: (error, _) {
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).clearSnackBars();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error.toString()),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
        },
        orElse: () {},
      );
    });
    final isLoading = ref.watch(authControllerProvider).isLoading;

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return PopScope(
      canPop: !isLoading,
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 16.0,
              ),
              child: Column(
                mainAxisAlignment: .center,
                crossAxisAlignment: .stretch,
                children: [
                  Text(
                    'Welcome to Cloudna',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 32.0),
                  PrimaryAuthButton(
                    key: const Key('register_button'),
                    text: 'CREATE ACCOUNT',
                    onPressed: () async {
                      final recoveryPhrase = await ref
                          .read(authControllerProvider.notifier)
                          .register();
                      if (recoveryPhrase == null) return;
                      if (!context.mounted) return;
                      ref.read(recoveryPhraseProvider.notifier).setRecoveryPhrase(recoveryPhrase);
                      RecoveryPhraseRoute().pushReplacement(context);
                    },
                    isLoading: isLoading,
                  ),
                  const SizedBox(height: 24),
                  SecondaryAuthButton(
                    text: 'Already have an account? Log In',
                    onPressed: isLoading
                        ? null
                        : () {
                            LoginRoute().go(context);
                          },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
