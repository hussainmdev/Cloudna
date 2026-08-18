import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/providers/crypto_state_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(child: Column(
        children: [
          Text(ref.read(cryptoStateProvider).value?.mnemonic?.sentence ?? 'no words'),
          const SizedBox(height: 20,),
          IconButton(onPressed: (){
            ref.read(supabaseAuthServiceProvider).logOut();
          }, icon: Icon(Icons.logout)),
        ],
      ),),
    );
  }
}
