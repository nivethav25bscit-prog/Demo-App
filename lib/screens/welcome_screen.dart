import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:scamora/screens/login_screen.dart';
import 'package:scamora/theme/theme.dart';

/// Welcome screen for Scamora with futuristic dark styling,
/// cybersecurity illustration, tagline, and Login / Register actions.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    this.onLoginPressed,
    this.onRegisterPressed,
  });

  final VoidCallback? onLoginPressed;
  final VoidCallback? onRegisterPressed;

  void _showPlaceholderAction(BuildContext context, String action) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$action screen coming soon.'),
          backgroundColor: ScamoraColors.deepNavy,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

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
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: ScamoraSpacing.lg,
                  vertical: ScamoraSpacing.lg,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - ScamoraSpacing.lg * 2,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const _StatusBadge(),
                        const Spacer(),
                        const Center(
                          child: _CyberSecurityIllustration(size: 230),
                        ),
                        const SizedBox(height: ScamoraSpacing.xl),
                        Text(
                          'SCAMORA',
                          textAlign: TextAlign.center,
                          style: textTheme.displaySmall?.copyWith(
                            letterSpacing: 6,
                            fontWeight: FontWeight.w800,
                            color: ScamoraColors.white,
                            shadows: [
                              Shadow(
                                color: ScamoraColors.neonCyan.withValues(alpha: 0.45),
                                blurRadius: 18,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: ScamoraSpacing.sm),
                        Text(
                          'Stay Alert. Stay Safe. Stop Scams.',
                          textAlign: TextAlign.center,
                          style: textTheme.titleMedium?.copyWith(
                            color: ScamoraColors.skyBlue,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: ScamoraSpacing.md),
                        Text(
                          'Structured legal awareness, rights, and scam defense guidance at your fingertips.',
                          textAlign: TextAlign.center,
                          style: textTheme.bodyMedium?.copyWith(
                            color: ScamoraColors.white.withValues(alpha: 0.72),
                          ),
                        ),
                        const Spacer(),
                        const SizedBox(height: ScamoraSpacing.lg),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: ScamoraRadius.button,
                            boxShadow: ScamoraShadows.glowEmerald,
                          ),
                          child: ElevatedButton(
                            onPressed: onLoginPressed ??
                                () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => const LoginScreen(),
                                    ),
                                  );
                                },
                            child: const Text('Login'),
                          ),
                        ),
                        const SizedBox(height: ScamoraSpacing.md),
                        OutlinedButton(
                          onPressed: onRegisterPressed ??
                              () => _showPlaceholderAction(context, 'Register'),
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
                          child: const Text('Register'),
                        ),
                        const SizedBox(height: ScamoraSpacing.sm),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: ScamoraSpacing.md,
          vertical: ScamoraSpacing.xs + 2,
        ),
        decoration: BoxDecoration(
          color: ScamoraColors.deepNavy.withValues(alpha: 0.85),
          borderRadius: ScamoraRadius.chip,
          border: Border.all(
            color: ScamoraColors.electricBlue.withValues(alpha: 0.6),
          ),
          boxShadow: ScamoraShadows.glowCyan,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: ScamoraColors.emeraldGreen,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: ScamoraSpacing.sm),
            Text(
              'LEGAL AWARENESS SHIELD',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: ScamoraColors.neonCyan,
                    letterSpacing: 1.4,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Custom vector cybersecurity illustration with concentric radar rings,
/// circuit nodes, and a central glowing protection shield.
class _CyberSecurityIllustration extends StatelessWidget {
  const _CyberSecurityIllustration({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size.square(size),
            painter: _CyberShieldPainter(),
          ),
          Container(
            width: size * 0.42,
            height: size * 0.42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ScamoraColors.deepNavy.withValues(alpha: 0.9),
              border: Border.all(
                color: ScamoraColors.neonCyan.withValues(alpha: 0.8),
                width: 2,
              ),
              boxShadow: ScamoraShadows.glowCyan,
            ),
            child: Icon(
              Icons.verified_user_outlined,
              size: size * 0.22,
              color: ScamoraColors.emeraldGreen,
            ),
          ),
        ],
      ),
    );
  }
}

class _CyberShieldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = size.width * 0.46;

    // Outer dashed-like arc rings
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = ScamoraColors.electricBlue.withValues(alpha: 0.45);

    canvas.drawCircle(center, outerRadius, ringPaint);
    canvas.drawCircle(
      center,
      outerRadius * 0.78,
      ringPaint..color = ScamoraColors.neonCyan.withValues(alpha: 0.3),
    );

    // Highlighted cyan radar arcs
    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..color = ScamoraColors.neonCyan;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: outerRadius),
      -math.pi * 0.35,
      math.pi * 0.5,
      false,
      arcPaint,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: outerRadius),
      math.pi * 0.65,
      math.pi * 0.45,
      false,
      arcPaint..color = ScamoraColors.emeraldGreen,
    );

    // Circuit lines and nodes at 45-degree intervals
    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = ScamoraColors.skyBlue.withValues(alpha: 0.45);

    final nodePaint = Paint()..style = PaintingStyle.fill;

    for (var i = 0; i < 6; i++) {
      final angle = (math.pi / 3) * i - math.pi / 6;
      final start = Offset(
        center.dx + math.cos(angle) * (outerRadius * 0.56),
        center.dy + math.sin(angle) * (outerRadius * 0.56),
      );
      final end = Offset(
        center.dx + math.cos(angle) * (outerRadius * 0.96),
        center.dy + math.sin(angle) * (outerRadius * 0.96),
      );
      canvas.drawLine(start, end, linePaint);

      nodePaint.color =
          i.isEven ? ScamoraColors.neonCyan : ScamoraColors.emeraldGreen;
      canvas.drawCircle(end, 4, nodePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
