import 'package:cloudna/core/auth/enums/username_state.dart';
import 'package:cloudna/core/auth/providers/register_form_state_notifier.dart';
import 'package:cloudna/core/config/routes.dart';
import 'package:flutter/material.dart';
import 'package:cloudna/core/auth/widgets/auth_widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class RegisterScreen extends HookConsumerWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      registerFormStateProvider.select((state) => state.generalError),
      (previous, current) {
        if (current == null) return;
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(current),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      },
    );
    final isLoading = ref.watch(
      registerFormStateProvider.select((s) => s.isLoading),
    );
    final usernameError = ref.watch(
      registerFormStateProvider.select((s) => s.usernameError),
    );
    final passwordError = ref.watch(
      registerFormStateProvider.select((s) => s.passwordError),
    );
    final confirmPasswordError = ref.watch(
      registerFormStateProvider.select((s) => s.confirmPasswordError),
    );
    final usernameState = ref.watch(
      registerFormStateProvider.select((s) => s.usernameState),
    );
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final obscurePassword = useState(true);

    final successColor = colorScheme.secondary;

    final usernameStateIcon = switch (usernameState) {
      UsernameState.available => Icon(Icons.check_circle, color: successColor),
      UsernameState.unavailable => Icon(Icons.error, color: colorScheme.error),
      UsernameState.checking => SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2.0,
          color: colorScheme.primary,
        ),
      ),
      UsernameState.error => Icon(Icons.error, color: colorScheme.error),
      _ => null,
    };
    return Scaffold(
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
                  'Create Account',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 28),

                AuthTextField(
                  label: 'Username',
                  onChanged: (value) => ref
                      .read(registerFormStateProvider.notifier)
                      .onUsernameChanged(value),
                  forceErrorText: usernameError,
                  prefixIcon: Icons.person_outline,
                  borderSide: BorderSide(color: successColor, width: 1.5),
                  suffixIcon: usernameStateIcon,
                ),
                const SizedBox(height: 14),
                AuthTextField(
                  label: 'Password',
                  onChanged: (value) => ref
                      .read(registerFormStateProvider.notifier)
                      .onPasswordChanged(value),
                  forceErrorText: passwordError,
                  prefixIcon: Icons.lock_outline,
                  obscureText: obscurePassword.value,
                  helperText: 'At least 8 characters',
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
                const SizedBox(height: 14),
                AuthTextField(
                  label: 'Confirm Password',
                  onChanged: (value) => ref
                      .read(registerFormStateProvider.notifier)
                      .onConfirmPasswordChanged(value),
                  forceErrorText: confirmPasswordError,
                  prefixIcon: Icons.lock_outline,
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
                const SizedBox(height: 24),

                PrimaryAuthButton(
                  text: 'SIGN UP',
                  onPressed: () {
                    // Handled by Riverpod auth controller
                  },
                  isLoading: isLoading,
                ),
                const SizedBox(height: 12),

                SecondaryAuthButton(
                  text: 'Sign Up with Google',
                  icon: Image.network(
                    'https://upload.wikimedia.org/wikipedia/commons/5/53/Google_%22G%22_Logo.svg',
                    height: 20,
                    width: 20,
                    errorBuilder: (context, error, stackTrace) => Icon(
                      Icons.g_mobiledata,
                      color: colorScheme.error,
                      size: 24,
                    ),
                  ),
                  onPressed: () {},
                ),
                const SizedBox(height: 24),

                SecondaryAuthButton(
                  text: 'Already have an account? Log In',
                  onPressed: () {
                    LoginRoute().go(context);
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
