import 'package:cloudna/app.dart';
import 'package:cloudna/core/providers/keys_box_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  final box = await Hive.openBox('keys');
  await Supabase.initialize(
    url: 'https://lpnrngwmhjuusoiqcmaw.supabase.co',
    publishableKey: 'sb_publishable_Heb76fnD6PLocW9r3kZGmA_GJz6fnXy',
  );
  runApp(ProviderScope(overrides: [keysBoxProvider.overrideWithValue(box)], child: Cloudna()));
}
