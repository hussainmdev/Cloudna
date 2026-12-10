import 'package:cloudna/core/config/router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Cloudna extends ConsumerWidget {
  const Cloudna({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    const wallpaperGreen = Color(0xFF6C8C65);
    const wallpaperCream = Color(0xFFF4F0E8);
    const wallpaperRose = Color(0xFFD7A8A1);

    final baseTheme = ColorScheme.fromSeed(
      seedColor: wallpaperGreen,
      brightness: Brightness.light,
    ).copyWith(
      primary: wallpaperGreen,
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFFE8F0DF),
      secondary: wallpaperRose,
      onSecondary: const Color(0xFF3E2D2B),
      surface: wallpaperCream,
      onSurface: const Color(0xFF2B4334),
      surfaceContainer: const Color(0xFFF8F5EE),
      surfaceContainerHighest: const Color(0xFFF1E9DE),
      outline: const Color(0xFF7B9476),
    );

    return MaterialApp.router(
      title: 'Cloudna',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: wallpaperCream,
        colorScheme: baseTheme,
        appBarTheme: const AppBarTheme(
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
        ),
        textTheme: ThemeData.light().textTheme.apply(
          bodyColor: const Color(0xFF2B4334),
          displayColor: const Color(0xFF2B4334),
        ),
      ),
      routerConfig: router,
    );
  }
}
