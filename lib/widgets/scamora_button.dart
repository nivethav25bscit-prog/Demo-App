import 'package:material_ui/material_ui.dart';
import 'package:scamora/theme/theme.dart';

enum ScamoraButtonVariant { primary, outlined }

/// Shared primary and outlined button component for Scamora.
class ScamoraButton extends StatelessWidget {
  const ScamoraButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = ScamoraButtonVariant.primary,
  });

  final String label;
  final VoidCallback? onPressed;
  final ScamoraButtonVariant variant;

  @override
  Widget build(BuildContext context) {
    if (variant == ScamoraButtonVariant.outlined) {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: ScamoraColors.neonCyan,
          side: const BorderSide(
            color: ScamoraColors.neonCyan,
            width: 1.5,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: ScamoraSpacing.lg,
            vertical: ScamoraSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: ScamoraRadius.button,
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        child: Text(label),
      );
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: ScamoraRadius.button,
        boxShadow: ScamoraShadows.glowEmerald,
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text(label),
      ),
    );
  }
}
