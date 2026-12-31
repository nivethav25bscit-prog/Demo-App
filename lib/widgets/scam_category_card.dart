import 'package:material_ui/material_ui.dart';
import 'package:scamora/data/scam_categories.dart';
import 'package:scamora/theme/theme.dart';

/// Reusable card displaying a scam category with icon, warning badge,
/// description, and tap navigation to its detail view.
class ScamCategoryCard extends StatelessWidget {
  const ScamCategoryCard({
    super.key,
    required this.category,
    required this.onTap,
  });

  final ScamCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final accentColor = category.warningLevel.color;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: ScamoraRadius.card,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(ScamoraSpacing.md),
          decoration: BoxDecoration(
            color: ScamoraColors.deepNavy,
            borderRadius: ScamoraRadius.card,
            border: Border.all(
              color: accentColor.withValues(alpha: 0.45),
            ),
            boxShadow: ScamoraShadows.sm,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.14),
                  borderRadius: ScamoraRadius.button,
                  border: Border.all(
                    color: accentColor.withValues(alpha: 0.5),
                  ),
                ),
                child: Icon(
                  category.icon,
                  color: accentColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: ScamoraSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            category.title,
                            style: textTheme.titleMedium?.copyWith(fontSize: 16),
                          ),
                        ),
                        const SizedBox(width: ScamoraSpacing.sm),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: ScamoraSpacing.sm,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: accentColor.withValues(alpha: 0.16),
                            borderRadius: ScamoraRadius.chip,
                          ),
                          child: Text(
                            category.warningLevel.label,
                            style: textTheme.labelMedium?.copyWith(
                              color: accentColor,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: ScamoraSpacing.xs),
                    Text(
                      category.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyMedium?.copyWith(
                        color: ScamoraColors.white.withValues(alpha: 0.78),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: ScamoraSpacing.xs),
              const Padding(
                padding: EdgeInsets.only(top: ScamoraSpacing.sm),
                child: Icon(
                  Icons.chevron_right_rounded,
                  color: ScamoraColors.skyBlue,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
