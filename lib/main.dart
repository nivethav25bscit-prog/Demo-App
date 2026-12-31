import 'package:material_ui/material_ui.dart';
import 'package:scamora/screens/welcome_screen.dart';
import 'package:scamora/theme/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Scamora',
      debugShowCheckedModeBanner: false,
      theme: ScamoraTheme.darkTheme,
      home: const WelcomeScreen(),
    );
  }
}
