import 'package:material_ui/material_ui.dart';
import 'package:scamora/theme/theme.dart';

/// Explains users' basic digital safety rights, privacy responsibilities,
/// safe online practices, and steps to take when encountering scams.
class RightsScreen extends StatelessWidget {
  const RightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: const Text('Rights & Responsibilities'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.6),
            radius: 1.3,
            colors: [
              ScamoraColors.deepNavy,
              ScamoraColors.midnightBlack,
            ],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(ScamoraSpacing.lg),
            children: [
              Text(
                'Know Your Digital Rights',
                style: textTheme.headlineMedium,
              ),
              const SizedBox(height: ScamoraSpacing.xs),
              Text(
                'Simple, clear guidance on what protects you online and what steps keep you safe.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: ScamoraSpacing.lg),
              const _RightsSection(
                icon: Icons.gavel_outlined,
                title: 'Basic Digital Safety Rights',
                accentColor: ScamoraColors.emeraldGreen,
                items: [
                  'Right to Safe Payments: You have the right to clear transaction details before approving any payment.',
                  'Right to Privacy: Companies must ask your permission before collecting or sharing your personal data.',
                  'Right to Dispute Fraud: You can ask your bank to freeze your card and investigate unauthorized charges.',
                  'Right to Report: You have the right to file a cybercrime complaint and receive a reference number.',
                ],
              ),
              const _RightsSection(
                icon: Icons.privacy_tip_outlined,
                title: 'Privacy Responsibilities',
                accentColor: ScamoraColors.neonCyan,
                items: [
                  'Keep Passwords & PINs Secret: Never share OTPs, ATM PINs, or account passwords with anyone.',
                  'Protect ID Documents: Share masked ID copies when possible and avoid posting IDs publicly.',
                  'Check App Permissions: Only grant camera, contacts, or storage access when an app truly needs it.',
                  'Think Before Posting: Avoid sharing your phone number, home address, or travel plans publicly.',
                ],
              ),
              const _RightsSection(
                icon: Icons.shield_outlined,
                title: 'Safe Online Practices',
                accentColor: ScamoraColors.skyBlue,
                items: [
                  'Use Strong Passwords & 2FA: Use a different password for each important account and turn on two-step login.',
                  'Verify Before Clicking: Check sender addresses and open official apps directly instead of tapping unknown links.',
                  'Keep Software Updated: Install phone and app updates quickly to fix security gaps.',
                  'Avoid Public Wi-Fi for Banking: Use mobile data or a trusted network when logging into bank apps.',
                ],
              ),
              const _RightsSection(
                icon: Icons.emergency_outlined,
                title: 'Steps When Encountering Scams',
                accentColor: ScamoraColors.warningYellow,
                items: [
                  '1. Stop Immediately: End the call or chat and do not send any money or codes.',
                  '2. Secure Your Accounts: Call your bank to block compromised cards and change affected passwords.',
                  '3. Save Evidence: Take screenshots of messages, phone numbers, links, and payment receipts.',
                  '4. Report the Scam: Contact your national cybercrime helpline and notify your bank right away.',
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RightsSection extends StatelessWidget {
  const _RightsSection({
    required this.icon,
    required this.title,
    required this.accentColor,
    required this.items,
  });

  final IconData icon;
  final String title;
  final Color accentColor;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(ScamoraSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.15),
                    borderRadius: ScamoraRadius.button,
                  ),
                  child: Icon(icon, color: accentColor, size: 22),
                ),
                const SizedBox(width: ScamoraSpacing.sm),
                Expanded(
                  child: Text(
                    title,
                    style: textTheme.titleMedium?.copyWith(color: accentColor),
                  ),
                ),
              ],
            ),
            const SizedBox(height: ScamoraSpacing.md),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: ScamoraSpacing.sm),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Icon(
                        Icons.check_circle_outline_rounded,
                        size: 16,
                        color: accentColor,
                      ),
                    ),
                    const SizedBox(width: ScamoraSpacing.sm),
                    Expanded(
                      child: Text(
                        item,
                        style: textTheme.bodyMedium?.copyWith(
                          color: ScamoraColors.white.withValues(alpha: 0.88),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
