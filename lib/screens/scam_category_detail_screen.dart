import 'package:material_ui/material_ui.dart';
import 'package:scamora/data/scam_categories.dart';
import 'package:scamora/theme/theme.dart';

/// Detail view for a selected scam category with warning level and legal guidance.
class ScamCategoryDetailScreen extends StatelessWidget {
  const ScamCategoryDetailScreen({
    super.key,
    required this.category,
  });

  final ScamCategory category;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final accentColor = category.warningLevel.color;

    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: Text(category.title),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(ScamoraSpacing.lg),
          children: [
            Container(
              padding: const EdgeInsets.all(ScamoraSpacing.lg),
              decoration: BoxDecoration(
                color: ScamoraColors.deepNavy,
                borderRadius: ScamoraRadius.card,
                border: Border.all(
                  color: accentColor.withValues(alpha: 0.55),
                ),
                boxShadow: ScamoraShadows.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: accentColor.withValues(alpha: 0.16),
                          borderRadius: ScamoraRadius.button,
                        ),
                        child: Icon(
                          category.icon,
                          color: accentColor,
                          size: 30,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: ScamoraSpacing.md,
                          vertical: ScamoraSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          color: accentColor.withValues(alpha: 0.16),
                          borderRadius: ScamoraRadius.chip,
                          border: Border.all(color: accentColor),
                        ),
                        child: Text(
                          '${category.warningLevel.label} RISK',
                          style: textTheme.labelMedium?.copyWith(
                            color: accentColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: ScamoraSpacing.md),
                  Text(
                    category.title,
                    style: textTheme.headlineMedium,
                  ),
                  const SizedBox(height: ScamoraSpacing.sm),
                  Text(
                    category.description,
                    style: textTheme.bodyLarge?.copyWith(
                      color: ScamoraColors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: ScamoraSpacing.lg),
            Text(
              'Legal Awareness & Protection',
              style: textTheme.titleMedium,
            ),
            const SizedBox(height: ScamoraSpacing.sm),
            const _GuidanceTile(
              icon: Icons.gavel_outlined,
              title: 'Your Rights',
              body:
                  'You have the right to dispute unauthorized transactions promptly and file a formal cybercrime complaint with supporting evidence.',
            ),
            const _GuidanceTile(
              icon: Icons.fact_check_outlined,
              title: 'Immediate Precautions',
              body:
                  'Verify sender identities independently, never share OTPs or PINs, and avoid clicking unsolicited payment or login links.',
            ),
          ],
        ),
      ),
    );
  }
}

class _GuidanceTile extends StatelessWidget {
  const _GuidanceTile({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(ScamoraSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: ScamoraColors.neonCyan),
            const SizedBox(width: ScamoraSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: textTheme.titleMedium),
                  const SizedBox(height: ScamoraSpacing.xs),
                  Text(
                    body,
                    style: textTheme.bodyMedium?.copyWith(
                      color: ScamoraColors.white.withValues(alpha: 0.8),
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
