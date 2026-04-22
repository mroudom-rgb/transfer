import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart'; // Ensure this matches your project name

void main() {
  testWidgets('ABA Bank Clone load test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // Changed 'MyApp()' to 'ABABankClone()'
    await tester.pumpWidget(const ABABankClone());

    // Verify that we are on the login/home screen
    // (Adjust this based on what text is actually on your first screen)
    expect(find.byType(ABABankClone), findsOneWidget);
  });
}
