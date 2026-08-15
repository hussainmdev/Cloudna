import 'package:cloudna/core/constants/validator_messages.dart';
import 'package:cloudna/features/home/screens/home_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/material.dart';
import 'package:cloudna/main.dart' as app;

void main() {
  LiveTestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await Supabase.initialize(
      url: 'https://your-supabase-url.supabase.co',
      publishableKey: 'your-anon-key',
    );
  });
  tearDown(() async {
    await Supabase.instance.client.auth.signOut();
  });
  group('test login', () {
    testWidgets('should log in and navigate to home screen', (
      WidgetTester tester,
    ) async {
      const validEmail = 'user@example.com';
      const validPassword = 'password123';
      app.main();
      await tester.pumpAndSettle();

      // Enter credentials
      await tester.enterText(
        find.byKey(const Key('login_email_field')),
        validEmail,
      );
      await tester.enterText(
        find.byKey(const Key('login_password_field')),
        validPassword,
      );
      await tester.tap(find.byKey(const Key('login_button')));
      await tester.pumpAndSettle();
      
      // Verify navigation to home screen
      expect(find.byType(HomeScreen), findsOneWidget);
    });
    testWidgets('should display error message for invalid credentials', (
      WidgetTester tester,
    ) async {
      const invalidEmail = 'user@example.com';
      const invalidPassword = 'wrongpassword';
      app.main();
      await tester.pumpAndSettle();

      // Enter invalid credentials
      await tester.enterText(
        find.byKey(const Key('login_email_field')),
        invalidEmail,
      );
      await tester.enterText(
        find.byKey(const Key('login_password_field')),
        invalidPassword,
      );
      await tester.tap(find.byKey(const Key('login_button')));
      await tester.pumpAndSettle();

      // Verify error message is displayed
      expect(find.text(), findsOneWidget);
    });
  });
}
