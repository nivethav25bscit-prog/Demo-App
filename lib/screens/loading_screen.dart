import 'package:material_ui/material_ui.dart';
import 'package:scamora/theme/theme.dart';

/// Loading screen displayed while Scamora checks the saved user session.
class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.35),
            radius: 1.15,
            colors: [
              ScamoraColors.deepNavy,
              ScamoraColors.midnightBlack,
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ScamoraColors.deepNavy,
                  border: Border.all(
                    color: ScamoraColors.neonCyan.withValues(alpha: 0.8),
                    width: 2,
                  ),
                  boxShadow: ScamoraShadows.glowCyan,
                ),
                child: const Icon(
                  Icons.verified_user_outlined,
                  color: ScamoraColors.emeraldGreen,
                  size: 40,
                ),
              ),
              const SizedBox(height: ScamoraSpacing.lg),
              Text(
                'SCAMORA',
                style: textTheme.headlineMedium?.copyWith(
                  letterSpacing: 5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: ScamoraSpacing.lg),
              const SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: ScamoraColors.neonCyan,
                ),
              ),
              const SizedBox(height: ScamoraSpacing.md),
              Text(
                'Checking saved session...',
                style: textTheme.bodyMedium?.copyWith(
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
