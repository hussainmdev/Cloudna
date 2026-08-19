import 'package:cloudna/app.dart';
import 'package:cloudna/core/providers/keys_box_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  final box = await Hive.openBox<String>('keys');
  await Supabase.initialize(
    url: 'http://192.168.5.106:54321',
    publishableKey: 'sb_publishable_ACJWlzQHlZjBrEguHvfOxg_3BJgxAaH',
  );
  runApp(ProviderScope(overrides: [keysBoxProvider.overrideWithValue(box)], child: Cloudna()));
}
