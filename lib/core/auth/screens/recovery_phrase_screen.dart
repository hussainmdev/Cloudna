import 'package:cloudna/core/auth/providers/recovery_phrase_provider.dart';
import 'package:cloudna/core/config/routes.dart';
import 'package:cloudna/core/providers/backup_confirmation_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RecoveryPhraseScreen extends ConsumerWidget {
  const RecoveryPhraseScreen({super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<String> recoveryWords = ref.watch(recoveryPhraseProvider);
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(title: const Text('Recovery Phrase')),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Write down your recovery phrase',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Text(
                'Please write down these secret 12 words in order and keep them in a safe place. These words are the only way to restore access to your space data when you log in',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              GridView.count(
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                shrinkWrap: true,
                children: recoveryWords
                    .map(
                      (word) => Card(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Stack(
                            children: [
                              Align(
                                alignment: Alignment.topLeft,
                                child: Text(
                                  (recoveryWords.indexOf(word) + 1).toString(),
                                ),
                              ),
                              Align(
                                alignment: .center,
                                child: Text(
                                  word,
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 16),
              Text(
                'Do not share your recovery phrase with anyone. We will never ask you for it.',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: .center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () async {
                  await ref.read(backupConfirmationProvider.notifier).markPhraseAsStored();
                  if (context.mounted) {
                    HomeRoute().go(context);
                  }
                  ref.invalidate(recoveryPhraseProvider);
                },

                child: const Text('I have written down my recovery phrase'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
