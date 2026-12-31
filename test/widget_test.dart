import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scamora/data/quiz_questions.dart';
import 'package:scamora/data/scam_categories.dart';
import 'package:scamora/i18n/app_localizations.dart';
import 'package:scamora/main.dart';
import 'package:scamora/navigation/app_router.dart';
import 'package:scamora/screens/bookmarks_screen.dart';
import 'package:scamora/screens/emergency_screen.dart';
import 'package:scamora/screens/home_screen.dart';
import 'package:scamora/screens/login_screen.dart';
import 'package:scamora/screens/message_checker_screen.dart';
import 'package:scamora/screens/profile_screen.dart';
import 'package:scamora/screens/quiz_screen.dart';
import 'package:scamora/screens/register_screen.dart';
import 'package:scamora/screens/resources_screen.dart';
import 'package:scamora/screens/rights_screen.dart';
import 'package:scamora/screens/scam_examples_screen.dart';
import 'package:scamora/services/auth_service.dart';
import 'package:scamora/services/bookmarks_service.dart';
import 'package:scamora/services/learning_progress_service.dart';
import 'package:scamora/services/reminder_service.dart';
import 'package:scamora/theme/theme.dart';
import 'package:scamora/utils/validation.dart';
import 'package:scamora/widgets/learning_progress_card.dart';
import 'package:scamora/widgets/scam_category_card.dart';
import 'package:scamora/widgets/scamora_state_views.dart';

void main() {
  testWidgets('MyApp shows LoadingScreen then WelcomeScreen when logged out', (
    WidgetTester tester,
  ) async {
    ScamoraAuthService.instance.reset();
    await tester.pumpWidget(const MyApp());

    expect(find.text('Checking saved session...'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.text('SCAMORA'), findsOneWidget);
    expect(find.text('Stay Alert. Stay Safe. Stop Scams.'), findsOneWidget);

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome Back'), findsOneWidget);

    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();
    expect(find.text('Create Account'), findsOneWidget);
  });

  testWidgets('MyApp shows AppStack HomeScreen when user is already logged in', (
    WidgetTester tester,
  ) async {
    final auth = ScamoraAuthService.instance;
    auth.reset();
    auth.register(
      name: 'Nivetha',
      email: 'nivetha@scamora.org',
      password: 'Password1',
      confirmPassword: 'Password1',
    );

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.text('Welcome, Nivetha'), findsOneWidget);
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

  testWidgets('HomeScreen renders AppStack dashboard sections', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: const HomeScreen(userLabel: 'Nivetha'),
      ),
    );

    expect(find.text('Welcome, Nivetha'), findsOneWidget);
    expect(find.text('Search scams, rights, or resources...'), findsOneWidget);
    expect(find.text('Scam Awareness Statistics'), findsOneWidget);
    expect(find.text('Category Shortcuts'), findsOneWidget);
    expect(find.text('Daily Safety Tip'), findsOneWidget);
    expect(find.text('Emergency Help'), findsOneWidget);
  });

  test('ScamoraValidation validates name, email, password, and match', () {
    expect(ScamoraValidation.validateName(''), isNotNull);
    expect(ScamoraValidation.validateName('A'), isNotNull);
    expect(ScamoraValidation.validateName('Nivetha'), isNull);

    expect(ScamoraValidation.validateEmail('invalid'), isNotNull);
    expect(ScamoraValidation.validateEmail('user@scamora.org'), isNull);

    expect(ScamoraValidation.validatePassword('12345'), isNotNull);
    expect(ScamoraValidation.validatePassword('abcdef'), isNotNull);
    expect(ScamoraValidation.validatePassword('Safe123'), isNull);

    expect(
      ScamoraValidation.validateConfirmPassword('Safe123', 'Other123'),
      'Passwords do not match.',
    );
    expect(
      ScamoraValidation.validateConfirmPassword('Safe123', 'Safe123'),
      isNull,
    );
  });

  test('ScamoraAuthService handles register, duplicate, login, wrong password, and logout', () {
    final auth = ScamoraAuthService.instance;
    auth.reset();

    final regResult = auth.register(
      name: 'Nivetha',
      email: 'nivetha@scamora.org',
      password: 'Password1',
      confirmPassword: 'Password1',
    );
    expect(regResult.success, isTrue);
    expect(auth.isAuthenticated, isTrue);

    final dupResult = auth.register(
      name: 'Nivetha',
      email: 'nivetha@scamora.org',
      password: 'Password1',
      confirmPassword: 'Password1',
    );
    expect(dupResult.success, isFalse);
    expect(dupResult.error, 'An account with this email already exists.');

    auth.logout();
    expect(auth.isAuthenticated, isFalse);

    final badPassword = auth.login(
      email: 'nivetha@scamora.org',
      password: 'WrongPassword1',
    );
    expect(badPassword.success, isFalse);
    expect(badPassword.error, 'Incorrect password. Please try again.');

    final okLogin = auth.login(
      email: 'nivetha@scamora.org',
      password: 'Password1',
    );
    expect(okLogin.success, isTrue);
    expect(auth.isAuthenticated, isTrue);
  });

  test('scamCategories includes all 9 required scam categories', () {
    expect(scamCategories.length, 9);
    final titles = scamCategories.map((c) => c.title).toList();
    expect(titles, containsAll([
      'Online Shopping Scams',
      'UPI Scams',
      'Phishing Scams',
      'Job Scams',
      'Investment Scams',
      'Lottery Scams',
      'Social Media Scams',
      'Banking Scams',
      'Identity Theft Scams',
    ]));
  });

  testWidgets('ScamCategoryCard navigates to ScamDetailsScreen on tap', (
    WidgetTester tester,
  ) async {
    final category = scamCategories[1]; // UPI Scams
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        onGenerateRoute: AppRouter.onGenerateRoute,
        home: Builder(
          builder: (context) => Scaffold(
            body: ScamCategoryCard(
              category: category,
              onTap: () => AppRouter.toCategoryDetail(context, category),
            ),
          ),
        ),
      ),
    );

    expect(find.text(category.title), findsOneWidget);
    await tester.tap(find.text(category.title));
    await tester.pumpAndSettle();

    expect(find.text('Meaning'), findsOneWidget);
    expect(find.text('How It Works'), findsOneWidget);
    expect(find.text('Common Warning Signs'), findsOneWidget);
    expect(find.text('Prevention Methods'), findsOneWidget);
    expect(find.text('Practical Example'), findsOneWidget);
    expect(find.text(category.meaning), findsOneWidget);
  });

  testWidgets('RightsScreen renders all four rights and responsibilities sections', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: const RightsScreen(),
      ),
    );

    expect(find.text('Rights & Responsibilities'), findsOneWidget);
    expect(find.text('Basic Digital Safety Rights'), findsOneWidget);
    expect(find.text('Privacy Responsibilities'), findsOneWidget);
    expect(find.text('Safe Online Practices'), findsOneWidget);
    expect(find.text('Steps When Encountering Scams'), findsOneWidget);
  });

  test('quizQuestions contains at least 20 valid questions across all 5 topics', () {
    expect(quizQuestions.length, greaterThanOrEqualTo(20));

    final topics = quizQuestions.map((q) => q.topic).toSet();
    expect(
      topics,
      containsAll([
        'UPI Fraud',
        'Phishing',
        'Fake Jobs',
        'OTP Theft',
        'Online Shopping Scams',
      ]),
    );

    for (final q in quizQuestions) {
      expect(q.options.length, 4);
      expect(q.correctIndex, inInclusiveRange(0, 3));
      expect(q.explanation.trim(), isNotEmpty);
    }
  });

  testWidgets('QuizScreen scores answers, shows explanation, results, and retries', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: QuizScreen(questions: quizQuestions.take(2).toList()),
      ),
    );

    expect(find.text('Question 1 of 2'), findsOneWidget);
    await tester.tap(find.text(quizQuestions[0].correctAnswer));
    await tester.pump();

    expect(find.text('Correct!'), findsOneWidget);
    expect(find.text(quizQuestions[0].explanation), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pump();

    expect(find.text('Question 2 of 2'), findsOneWidget);
    await tester.tap(find.text(quizQuestions[1].correctAnswer));
    await tester.pump();

    await tester.tap(find.text('See Results'));
    await tester.pump();

    expect(find.text('Quiz Complete!'), findsOneWidget);
    expect(find.text('2 / 2 (100%)'), findsOneWidget);

    await tester.tap(find.text('Retry Quiz'));
    await tester.pump();

    expect(find.text('Question 1 of 2'), findsOneWidget);
  });

  testWidgets('ScamExamplesScreen displays realistic examples and warning signs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: const ScamExamplesScreen(),
      ),
    );

    expect(find.text('Real-Life Scam Examples'), findsOneWidget);
    expect(find.text('Spot the Red Flags'), findsOneWidget);
    expect(find.text('Fake Bank KYC Suspension SMS'), findsOneWidget);
    expect(find.text('Warning Signs'), findsWidgets);
  });

  testWidgets('MessageCheckerScreen analyzes suspicious text and displays disclaimer', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: const MessageCheckerScreen(),
      ),
    );

    expect(
      find.textContaining('cannot guarantee scam detection'),
      findsOneWidget,
    );

    await tester.enterText(
      find.byType(TextField),
      'URGENT: Verify your KYC and OTP at http://bank-verify.xyz',
    );
    await tester.tap(find.text('Analyze Message'));
    await tester.pump();

    expect(find.text('HIGH RISK INDICATORS'), findsOneWidget);
    expect(find.text('Detected Risk Indicators'), findsOneWidget);
  });

  testWidgets('EmergencyScreen shows 1930 helpline, portal, and fraud guidance', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: const EmergencyScreen(),
      ),
    );

    expect(find.text('Emergency Assistance'), findsOneWidget);
    expect(find.text('1930'), findsOneWidget);
    expect(find.text('cybercrime.gov.in'), findsOneWidget);
    expect(find.text('Suspected Financial Fraud'), findsOneWidget);
    expect(find.text('Account Compromise'), findsOneWidget);
    expect(find.text('Identity Theft'), findsOneWidget);
  });

  testWidgets('ResourcesScreen renders all organized safety resource sections', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: const ResourcesScreen(),
      ),
    );

    expect(find.text('Safety Resources'), findsOneWidget);
    expect(find.text('Cybersecurity Awareness'), findsOneWidget);
    expect(find.text('Reporting Information'), findsOneWidget);
    expect(find.text('Safety Guidelines'), findsOneWidget);
    expect(find.text('Useful Official Links'), findsOneWidget);
  });

  testWidgets('BookmarksScreen displays, filters, and removes saved bookmarks', (
    WidgetTester tester,
  ) async {
    final bookmarks = BookmarksService.instance;
    bookmarks.reset();
    bookmarks.toggle(
      const BookmarkItem(
        id: 'cat_upi',
        type: BookmarkType.category,
        title: 'UPI Scams',
        subtitle: 'Fraudulent collect requests and QR traps.',
      ),
    );
    bookmarks.toggle(
      const BookmarkItem(
        id: 'tip_otp',
        type: BookmarkType.tip,
        title: 'Never Share OTPs',
        subtitle: 'Legitimate banks never ask for OTPs.',
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: const BookmarksScreen(),
      ),
    );

    expect(find.text('UPI Scams'), findsOneWidget);
    expect(find.text('Never Share OTPs'), findsOneWidget);

    await tester.tap(find.text('Safety Tip'));
    await tester.pump();
    expect(find.text('Never Share OTPs'), findsOneWidget);
    expect(find.text('UPI Scams'), findsNothing);
  });

  testWidgets('ProfileScreen displays user info, stats, quiz scores, and bookmarks', (
    WidgetTester tester,
  ) async {
    final auth = ScamoraAuthService.instance;
    auth.reset();
    auth.register(
      name: 'Nivetha',
      email: 'nivetha@scamora.org',
      password: 'Password1',
      confirmPassword: 'Password1',
    );
    auth.recordQuizResult(18, 20);

    final bookmarks = BookmarksService.instance;
    bookmarks.reset();
    bookmarks.toggle(
      const BookmarkItem(
        id: 'cat_upi',
        type: BookmarkType.category,
        title: 'UPI Scams',
        subtitle: 'Fraudulent collect requests.',
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: const ProfileScreen(),
      ),
    );

    expect(find.text('Nivetha'), findsOneWidget);
    expect(find.text('nivetha@scamora.org'), findsOneWidget);
    expect(find.text('Best Score: 18'), findsOneWidget);
    expect(find.text('Last Quiz: 18 / 20'), findsOneWidget);
    expect(find.text('UPI Scams'), findsOneWidget);
    expect(find.text('Edit Profile'), findsOneWidget);
    expect(find.text('Logout'), findsOneWidget);

    final updated = auth.updateProfile(
      name: 'Nivetha V',
      email: 'nivetha.v@scamora.org',
    );
    expect(updated.success, isTrue);
    await tester.pump();

    expect(find.text('Nivetha V'), findsOneWidget);
    expect(find.text('nivetha.v@scamora.org'), findsOneWidget);
  });

  testWidgets('LearningProgressCard tracks completed topics and quiz scores', (
    WidgetTester tester,
  ) async {
    final progress = LearningProgressService.instance;
    progress.reset();

    progress.markTopicCompleted('upi');
    progress.markTopicCompleted('phishing');
    progress.recordQuizAttempt(16, 20);
    progress.recordQuizAttempt(18, 20);

    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: Scaffold(
          body: LearningProgressCard(progress: progress),
        ),
      ),
    );

    expect(find.text('Learning Progress'), findsOneWidget);
    expect(find.text('22% Complete'), findsOneWidget);
    expect(find.text('2/9'), findsOneWidget);
    expect(find.text('90%'), findsWidgets);
    expect(find.text('Recent Quiz Scores (Avg: 85%)'), findsOneWidget);
  });

  testWidgets('AppLocalizations supports EN, TA, HI and ResourcesScreen search works', (
    WidgetTester tester,
  ) async {
    final l10n = AppLocalizations.instance;
    l10n.reset();
    expect(l10n.text('welcomePrefix'), 'Welcome');

    l10n.setLanguage(AppLanguage.ta);
    expect(l10n.text('welcomePrefix'), 'வணக்கம்');

    l10n.setLanguage(AppLanguage.hi);
    expect(l10n.text('welcomePrefix'), 'स्वागत है');

    l10n.reset();
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: const ResourcesScreen(),
      ),
    );

    expect(find.text('Cyber Swachhta Kendra'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'CERT-In');
    await tester.pump();

    expect(find.text('CERT-In Security Advisories'), findsOneWidget);
    expect(find.text('Cyber Swachhta Kendra'), findsNothing);
  });

  testWidgets('ReminderService respects user permission and state views render', (
    WidgetTester tester,
  ) async {
    final reminders = ReminderService.instance;
    reminders.reset();

    expect(reminders.enableWithPermission(userGrantedPermission: false), isFalse);
    expect(reminders.dailyRemindersEnabled, isFalse);

    expect(reminders.enableWithPermission(userGrantedPermission: true), isTrue);
    expect(reminders.dailyRemindersEnabled, isTrue);

    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: const Scaffold(
          body: Column(
            children: [
              ScamoraErrorBanner(message: 'Invalid credentials'),
              ScamoraEmptyState(
                icon: Icons.search_off_rounded,
                title: 'Nothing Found',
                message: 'Try a different keyword.',
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Invalid credentials'), findsOneWidget);
    expect(find.text('Nothing Found'), findsOneWidget);
  });
}
