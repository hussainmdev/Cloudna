import 'dart:convert';

import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/config/routes.dart';
import 'package:cloudna/core/space/providers/space_state_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spaceKeyResult = ref.watch(spaceStateProvider).value;
    final spaceKey = spaceKeyResult != null
        ? base64UrlEncode(spaceKeyResult.spaceKey)
        : 'No space key found';
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        children: [
          const SizedBox(height: 20),
          Text(spaceKey),
          const SizedBox(height: 20),
          IconButton(
            onPressed: () {
              ref.read(supabaseAuthServiceProvider).logOut();
            },
            icon: Icon(Icons.logout),
          ),
          const SizedBox(height: 20),
          IconButton(onPressed: () {
            ChatRoute().push(context);
          }, icon: Icon(Icons.message))
        ],
      ),
    );
  }
}
