import 'package:material_ui/material_ui.dart';
import 'package:scamora/data/scam_categories.dart';
import 'package:scamora/navigation/app_routes.dart';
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
import 'package:scamora/screens/scam_details_screen.dart';
import 'package:scamora/screens/scam_examples_screen.dart';
import 'package:scamora/screens/welcome_screen.dart';

/// Central router managing Scamora's AuthStack (Welcome, Login, Register)
/// and AppStack (authenticated application screens).
abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      // AuthStack
      case AppRoutes.welcome:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const WelcomeScreen(),
        );
      case AppRoutes.login:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const LoginScreen(),
        );
      case AppRoutes.register:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const RegisterScreen(),
        );

      // AppStack
      case AppRoutes.home:
        final userLabel = settings.arguments as String?;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => HomeScreen(userLabel: userLabel),
        );
      case AppRoutes.categoryDetail:
        final category = settings.arguments as ScamCategory;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => ScamDetailsScreen(category: category),
        );
      case AppRoutes.rights:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const RightsScreen(),
        );
      case AppRoutes.quiz:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const QuizScreen(),
        );
      case AppRoutes.examples:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ScamExamplesScreen(),
        );
      case AppRoutes.messageChecker:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const MessageCheckerScreen(),
        );
      case AppRoutes.emergency:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const EmergencyScreen(),
        );
      case AppRoutes.resources:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ResourcesScreen(),
        );
      case AppRoutes.bookmarks:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const BookmarksScreen(),
        );
      case AppRoutes.profile:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ProfileScreen(),
        );

      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const WelcomeScreen(),
        );
    }
  }

  static void toLogin(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.login);
  }

  static void toRegister(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.register);
  }

  static void replaceWithLogin(BuildContext context) {
    Navigator.of(context).pushReplacementNamed(AppRoutes.login);
  }

  static void replaceWithRegister(BuildContext context) {
    Navigator.of(context).pushReplacementNamed(AppRoutes.register);
  }

  static void enterAppStack(BuildContext context, {String? userLabel}) {
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.home,
      (route) => false,
      arguments: userLabel,
    );
  }

  static void exitToAuthStack(BuildContext context) {
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.welcome,
      (route) => false,
    );
  }

  static void toCategoryDetail(BuildContext context, ScamCategory category) {
    Navigator.of(context).pushNamed(
      AppRoutes.categoryDetail,
      arguments: category,
    );
  }

  static void toRights(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.rights);
  }

  static void toQuiz(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.quiz);
  }

  static void toExamples(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.examples);
  }

  static void toMessageChecker(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.messageChecker);
  }

  static void toEmergency(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.emergency);
  }

  static void toResources(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.resources);
  }

  static void toBookmarks(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.bookmarks);
  }

  static void toProfile(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.profile);
  }
}
