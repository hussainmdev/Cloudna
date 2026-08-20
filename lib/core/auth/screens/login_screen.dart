import 'package:cloudna/core/auth/providers/login_form_state_notifier.dart';
import 'package:cloudna/core/config/routes.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:cloudna/core/auth/widgets/auth_widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LoginScreen extends HookConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(loginFormStateProvider.select((state) => state.generalError), (
      previous,
      current,
    ) {
      if (current == null) return;
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(current),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    });

    final isLoading = ref.watch(
      loginFormStateProvider.select((s) => s.isLoading),
    );
    final usernameError = ref.watch(
      loginFormStateProvider.select((s) => s.usernameError),
    );
    final passwordError = ref.watch(
      loginFormStateProvider.select((s) => s.passwordError),
    );

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final obscurePassword = useState(true);

    return Scaffold(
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
                  'Welcome Back',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 36),

                AuthTextField(
                  label: 'Useername',
                  prefixIcon: Icons.alternate_email,
                  forceErrorText: usernameError,
                  onChanged: (value) {
                    ref
                        .read(loginFormStateProvider.notifier)
                        .onUsernameChanged(value);
                  },
                  borderSide: BorderSide(
                    color: colorScheme.outline,
                    width: 1.5,
                  ),
                ),
                const SizedBox(height: 16),

                AuthTextField(
                  label: 'Password',
                  prefixIcon: Icons.lock_outline,
                  forceErrorText: passwordError,
                  onChanged: (value) {
                    ref
                        .read(loginFormStateProvider.notifier)
                        .onPasswordChanged(value);
                  },
                  obscureText: obscurePassword.value,
                  suffixIcon: IconButton(
                    icon: Icon(
                      obscurePassword.value
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    onPressed: () {
                      obscurePassword.value = !obscurePassword.value;
                    },
                  ),
                ),

                const SizedBox(height: 16),

                PrimaryAuthButton(
                  text: 'LOG IN',
                  onPressed: () async {
                    await ref.read(loginFormStateProvider.notifier).submit();
                    if (!context.mounted) return;
                    RestoreIdentityRoute().go(context);
                  },
                  isLoading: isLoading,
                ),

                const SizedBox(height: 32),

                SecondaryAuthButton(
                  key: const Key('navigate_to_register_button'),
                  text: "Don't have an account? Create one",
                  onPressed: () {
                    RegisterRoute().go(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
