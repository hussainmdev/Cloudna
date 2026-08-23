import 'package:cloudna/core/auth/providers/auth_controller.dart';
import 'package:cloudna/core/config/routes.dart';
import 'package:cloudna/core/providers/backup_confirmation_provider.dart';
import 'package:cloudna/core/shared/utils/validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class RestoreIdentityScreen extends ConsumerStatefulWidget {
  const RestoreIdentityScreen({super.key});

  @override
  ConsumerState<RestoreIdentityScreen> createState() =>
      _ConfirmRecoveryPhraseScreenState();
}

class _ConfirmRecoveryPhraseScreenState
    extends ConsumerState<RestoreIdentityScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phraseController = TextEditingController();

  @override
  void dispose() {
    _phraseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(backupConfirmationProvider, (_, current) {
      current.maybeWhen(
        error: (error, _) {
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).clearSnackBars();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error.toString()),
              backgroundColor: Colors.red,
            ),
          );
        },
        orElse: () {
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).clearSnackBars();
        },
      );
    });
    final isLoading = ref.watch(backupConfirmationProvider).isLoading;
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Verify Recovery Phrase'),
          automaticallyImplyLeading: false,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Restore encryption keys using your recovery phrase.',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Enter your 12-word recovery phrase to restore your encryption keys. If you lost them, you can refresh your keys. Note that refreshing keys will make you lose access to space data unless your partner adds you again once the keys are refreshed.',
                            style: TextStyle(color: Colors.grey, fontSize: 14),
                          ),
                          const SizedBox(height: 24),
                          TextFormField(
                            controller: _phraseController,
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
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: TextButton(
                              onPressed: () async {
                                final shouldLogOut = await _showRefreshDialog(
                                  context,
                                  ref,
                                );
                                if (shouldLogOut == true) {
                                  await ref
                                      .read(authControllerProvider.notifier)
                                      .logOut();
                                }
                              },
                              child: const Text(
                                'Lost your recovery phrase? Log out and create new account',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  FilledButton(
                    onPressed: isLoading
                        ? null
                        : () async {
                            if (!_formKey.currentState!.validate()) return;
                            final isValid = await ref
                                .read(backupConfirmationProvider.notifier)
                                .verifyPhrase(_phraseController.text);
                            if (isValid == null) return;
                            if (isValid) {
                              if (!context.mounted) return;
                              HomeRoute().go(context);
                              return;
                            }
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).clearSnackBars();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Invalid recovery phrase. Please try again.',
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                          },
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('Verify & Continue'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<bool?> _showRefreshDialog(BuildContext context, WidgetRef ref) {
    return showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Log out'),
          content: const Text('Are you sure you want to log out?'),
          actions: [
            TextButton(
              onPressed: () {
                context.pop(false);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                context.pop(true);
              },
              child: const Text('Log out'),
            ),
          ],
        );
      },
    );
  }
}
