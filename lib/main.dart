import 'package:material_ui/material_ui.dart';
import 'package:scamora/navigation/app_router.dart';
import 'package:scamora/screens/home_screen.dart';
import 'package:scamora/screens/loading_screen.dart';
import 'package:scamora/screens/welcome_screen.dart';
import 'package:scamora/services/auth_service.dart';
import 'package:scamora/theme/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, this.restoreSessionOnStart = true});

  final bool restoreSessionOnStart;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _auth = ScamoraAuthService.instance;

  @override
  void initState() {
    super.initState();
    if (widget.restoreSessionOnStart) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _auth.restoreSession();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _auth,
      builder: (context, _) {
        final Widget rootScreen;
        if (_auth.isInitializing) {
          rootScreen = const LoadingScreen();
        } else if (_auth.isAuthenticated) {
          rootScreen = HomeScreen(userLabel: _auth.currentUser?.name);
        } else {
          rootScreen = const WelcomeScreen();
        }

        return MaterialApp(
          title: 'Scamora',
          debugShowCheckedModeBanner: false,
          theme: ScamoraTheme.darkTheme,
          home: rootScreen,
          onGenerateRoute: AppRouter.onGenerateRoute,
        );
      },
    );
  }
}
