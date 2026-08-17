import 'package:cloudna/features/home/screens/home_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cloudna/main_dev.dart' as app_dev;
import 'package:flutter/material.dart';

void main() {
  LiveTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('registration flow', (WidgetTester tester) async {
    app_dev.main();
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('navigate_to_register_button')));
    await tester.pumpAndSettle();
    final uniqueUsername = 'testuser_${DateTime.now().millisecondsSinceEpoch}';
    final usernameField = find.descendant(
      of: find.byKey(const Key('register_username_field')),
      matching: find.byType(TextField),
    );
    await tester.enterText(usernameField, uniqueUsername);
    await tester.pump();
    expect(
      find.byKey(const Key('username_checking_indicator')),
      findsOneWidget,
    );
    await tester.runAsync(() async {
      await Future.value();
    });
    await tester.pump();
    expect(
      find.byKey(const Key('username_available_indicator')),
      findsOneWidget,
    );
    await tester.enterText(
      find.byKey(const Key('register_password_field')),
      'TestPassword123!',
    );
    await tester.enterText(
      find.byKey(const Key('register_confirm_password_field')),
      'TestPassword123!',
    );
    await tester.pumpAndSettle();
    final registerButtonFinder = find.descendant(
      of: find.byKey(const Key('register_button')),
      matching: find.byType(ElevatedButton),
    );
    final registerButton = tester.widget<ElevatedButton>(registerButtonFinder);
    await tester.tap(find.byKey(const Key('register_button')));
    await tester.pump();
    expect(
      find.descendant(
        of: registerButtonFinder,
        matching: find.byType(CircularProgressIndicator),
      ),
      findsOneWidget,
    );
    await tester.runAsync(() async {
      await Future.value();
    });
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
  });
}
