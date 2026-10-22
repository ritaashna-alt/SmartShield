import 'package:flutter_test/flutter_test.dart';

import 'package:smart_shield/main.dart';

void main() {
  testWidgets('SmartShield app smoke test - Login and Navigation', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const SmartShieldApp());

    // Verify Rider Login Screen is presented initially
    expect(find.text('SmartShield'), findsWidgets);
    expect(find.text('Rider Login'), findsOneWidget);

    // Click the 'Quick Demo Login' button
    await tester.tap(find.text('Quick Demo Login'));
    await tester.pumpAndSettle();

    // Verify Home Dashboard is displayed after login
    expect(find.text('Welcome, Rider'), findsOneWidget);
    expect(find.textContaining('SOS'), findsWidgets);
  });
}
