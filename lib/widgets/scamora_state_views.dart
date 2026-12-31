import 'package:material_ui/material_ui.dart';
import 'package:scamora/theme/theme.dart';

/// Polished, accessible empty state with subtle fade-in animation.
class ScamoraEmptyState extends StatelessWidget {
  const ScamoraEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      container: true,
      label: '$title. $message',
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.0, end: 1.0),
        duration: const Duration(milliseconds: 240),
        builder: (context, value, child) {
          return Opacity(
            opacity: value,
            child: Transform.translate(
              offset: Offset(0, (1 - value) * 8),
              child: child,
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(ScamoraSpacing.xl),
          decoration: BoxDecoration(
            color: ScamoraColors.deepNavy,
            borderRadius: ScamoraRadius.card,
            border: Border.all(
              color: ScamoraColors.electricBlue.withValues(alpha: 0.4),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: ScamoraColors.skyBlue, size: 44),
              const SizedBox(height: ScamoraSpacing.md),
              Text(
                title,
                textAlign: TextAlign.center,
                style: textTheme.titleMedium,
              ),
              const SizedBox(height: ScamoraSpacing.xs),
              Text(
                message,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: ScamoraColors.white.withValues(alpha: 0.78),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Accessible error banner announcing form or auth errors clearly.
class ScamoraErrorBanner extends StatelessWidget {
  const ScamoraErrorBanner({
    super.key,
    required this.message,
  });

  final String message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      label: 'Error: $message',
      child: Container(
        padding: const EdgeInsets.all(ScamoraSpacing.md),
        decoration: BoxDecoration(
          color: ScamoraColors.dangerRed.withValues(alpha: 0.14),
          borderRadius: ScamoraRadius.button,
          border: Border.all(color: ScamoraColors.dangerRed),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.error_outline_rounded,
              color: ScamoraColors.dangerRed,
            ),
            const SizedBox(width: ScamoraSpacing.sm),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: ScamoraColors.dangerRed,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
