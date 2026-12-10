import 'package:cloudna/core/auth/providers/auth_controller.dart';
import 'package:cloudna/core/config/routes.dart';
import 'package:cloudna/core/providers/backup_confirmation_provider.dart';
import 'package:cloudna/core/shared/utils/validator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cloudna/core/auth/widgets/auth_widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LoginScreen extends HookConsumerWidget {
  const LoginScreen({super.key});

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
    final phraseController = useTextEditingController();
    final formKey = useMemoized(() => GlobalKey<FormState>());
    return PopScope(
      canPop: !isLoading,
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Welcome back!',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),

                  const SizedBox(height: 36),

                  Form(
                    key: formKey,
                    child: TextFormField(
                      controller: phraseController,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        labelText: 'Recovery Phrase',
                        hintText: 'Enter 12 words separated by spaces',
                        errorMaxLines: 3,
                        border: OutlineInputBorder(),
                        alignLabelWithHint: true,
                      ),
                      validator: Validator.validateRecoveryPhrase,
                    ),
                  ),
                  Text(
                    'If you lost your phrase you can create a new account and ask your partner to add you again to your space',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),

                  const SizedBox(height: 16),

                  PrimaryAuthButton(
                    text: 'LOG IN',
                    onPressed: () async {
                      if (!formKey.currentState!.validate()) return;
                      final result = await ref
                          .read(authControllerProvider.notifier)
                          .login(phraseController.text);
                      if (!result) return;
                      await ref.read(backupConfirmationProvider.notifier).markPhraseAsStored();
                      if (!context.mounted) return;
                      ChatRoute().go(context);
                    },
                    isLoading: isLoading,
                  ),

                  const SizedBox(height: 32),

                  SecondaryAuthButton(
                    key: const Key('navigate_to_register_button'),
                    text: "Don't have an account? Create one",
                    onPressed: isLoading
                        ? null
                        : () {
                            RegisterRoute().go(context);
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
