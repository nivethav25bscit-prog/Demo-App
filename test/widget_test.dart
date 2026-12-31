import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scamora/main.dart';
import 'package:scamora/screens/home_screen.dart';
import 'package:scamora/screens/login_screen.dart';
import 'package:scamora/screens/register_screen.dart';
import 'package:scamora/theme/theme.dart';

void main() {
  testWidgets('WelcomeScreen renders and navigates to Login and Register', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('SCAMORA'), findsOneWidget);
    expect(find.text('Stay Alert. Stay Safe. Stop Scams.'), findsOneWidget);

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome Back'), findsOneWidget);

    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();
    expect(find.text('Create Account'), findsOneWidget);
  });

  testWidgets('LoginScreen renders all required fields and controls', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: const LoginScreen(),
      ),
    );

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Remember Me'), findsOneWidget);
    expect(find.text('Forgot Password?'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Register'), findsOneWidget);
    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);

    await tester.tap(find.byIcon(Icons.visibility_outlined));
    await tester.pump();
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
  });

  testWidgets('RegisterScreen renders all required fields and controls', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: const RegisterScreen(),
      ),
    );

    expect(find.text('Create Account'), findsOneWidget);
    expect(find.text('Name'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Confirm Password'), findsOneWidget);
    expect(find.text('I agree to the Terms and Conditions'), findsOneWidget);
    expect(find.text('Register'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('HomeScreen renders AppStack legal awareness hub', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: const HomeScreen(),
      ),
    );

    expect(find.text('Legal Awareness Hub'), findsOneWidget);
    expect(find.text('Key Definitions'), findsOneWidget);
    expect(find.text('Rights & Responsibilities'), findsOneWidget);
    expect(find.text('Concept Check'), findsOneWidget);
  });
}
