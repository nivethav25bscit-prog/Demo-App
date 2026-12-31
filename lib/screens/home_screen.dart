import 'package:material_ui/material_ui.dart';
import 'package:scamora/navigation/app_router.dart';
import 'package:scamora/services/auth_service.dart';
import 'package:scamora/theme/theme.dart';

/// Entry screen of the authenticated AppStack for Scamora.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.userLabel});

  final String? userLabel;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: const Text('SCAMORA'),
        actions: [
          IconButton(
            onPressed: () {
              ScamoraAuthService.instance.logout();
              AppRouter.exitToAuthStack(context);
            },
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(ScamoraSpacing.lg),
          children: [
            Text(
              userLabel != null && userLabel!.isNotEmpty
                  ? 'Welcome, $userLabel'
                  : 'Legal Awareness Hub',
              style: textTheme.headlineMedium,
            ),
            const SizedBox(height: ScamoraSpacing.xs),
            Text(
              'Explore structured definitions, rights, responsibilities, and scam defense guidance.',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: ScamoraSpacing.lg),
            const _TopicCard(
              icon: Icons.menu_book_outlined,
              title: 'Key Definitions',
              subtitle: 'Understand phishing, impersonation, and financial fraud terms.',
              accentColor: ScamoraColors.neonCyan,
            ),
            const _TopicCard(
              icon: Icons.gavel_outlined,
              title: 'Rights & Responsibilities',
              subtitle: 'Know your legal protections and reporting duties.',
              accentColor: ScamoraColors.emeraldGreen,
            ),
            const _TopicCard(
              icon: Icons.quiz_outlined,
              title: 'Concept Check',
              subtitle: 'Test your ability to spot red flags and respond safely.',
              accentColor: ScamoraColors.warningYellow,
            ),
          ],
        ),
      ),
    );
  }
}

class _TopicCard extends StatelessWidget {
  const _TopicCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accentColor,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(ScamoraSpacing.md),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.15),
                borderRadius: ScamoraRadius.button,
              ),
              child: Icon(icon, color: accentColor),
            ),
            const SizedBox(width: ScamoraSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: textTheme.titleMedium),
                  const SizedBox(height: ScamoraSpacing.xs),
                  Text(
                    subtitle,
                    style: textTheme.bodyMedium?.copyWith(
                      color: ScamoraColors.white.withValues(alpha: 0.78),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
