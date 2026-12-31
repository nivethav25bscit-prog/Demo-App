import 'package:flutter_test/flutter_test.dart';
import 'package:scamora/main.dart';

void main() {
  testWidgets('WelcomeScreen renders branding, tagline, and auth buttons', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('SCAMORA'), findsOneWidget);
    expect(find.text('Stay Alert. Stay Safe. Stop Scams.'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Register'), findsOneWidget);
  });
}
