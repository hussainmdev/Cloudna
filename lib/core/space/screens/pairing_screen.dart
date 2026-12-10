import 'package:cloudna/core/auth/providers/auth_state_provider.dart';
import 'package:cloudna/core/space/providers/pairing_request_controller.dart';
import 'package:cloudna/core/space/widgets/crockford_id_field.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PairingScreen extends ConsumerWidget {
  const PairingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userTag = ref.watch(authStateProvider).user?.tag;

    // TODO: clean this
    if (userTag == null) {
      const SizedBox.shrink();
    }

    ref.listen(pairingRequestControllerProvider, (_, current) {
      current.maybeWhen(
        orElse: () {},
        error: (error, _) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error.toString()),
              backgroundColor: Colors.red,
            ),
          );
        },
      );
    });

    final requestedTag = ref
        .watch(pairingRequestControllerProvider)
        .maybeWhen(data: (tag) => tag, orElse: () => null);
    final isLoading = ref.watch(pairingRequestControllerProvider).isLoading;

    void onCompleted(String tag) {
      if (isLoading) return;
      ref
          .read(pairingRequestControllerProvider.notifier)
          .sendPairingRequest(tag);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Pairing')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            const Text('your tag is', textAlign: .center,),
            Text(
              formatTag(userTag!),
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: .center,
            ),
            const SizedBox(height: 32),
            const Text('You must send pairing requests to each other to create a shared private space', textAlign: .center),
            const SizedBox(height: 16),
            CrockfordIdField(onCompleted: onCompleted),
            const SizedBox(height: 16),
            Text(
              isLoading
                  ? 'Sending pairing request...'
                  : requestedTag != null
                  ? 'Pairing request sent to ${formatTag(requestedTag)}'
                  : 'Enter your partner tag to send a pairing request.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  String formatTag(String tag) {
    final firstHalf = tag.substring(0, 4);
    final secondHalf = tag.substring(4);
    return '$firstHalf-$secondHalf';
  }
}
