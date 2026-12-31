import 'package:material_ui/material_ui.dart';
import 'package:scamora/theme/theme.dart';

/// Emergency assistance screen providing immediate instructions for
/// suspected financial fraud, account compromise, and identity theft,
/// including India's cybercrime helpline (1930) and official portal.
class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: const Text('Emergency Assistance'),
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
              Container(
                padding: const EdgeInsets.all(ScamoraSpacing.lg),
                decoration: BoxDecoration(
                  color: ScamoraColors.dangerRed.withValues(alpha: 0.14),
                  borderRadius: ScamoraRadius.card,
                  border: Border.all(color: ScamoraColors.dangerRed, width: 1.5),
                  boxShadow: ScamoraShadows.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.emergency_outlined,
                          color: ScamoraColors.dangerRed,
                          size: 28,
                        ),
                        const SizedBox(width: ScamoraSpacing.sm),
                        Expanded(
                          child: Text(
                            'India Cybercrime Helpline',
                            style: textTheme.titleLarge?.copyWith(
                              color: ScamoraColors.dangerRed,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: ScamoraSpacing.md),
                    const _HelplineRow(
                      icon: Icons.call_outlined,
                      label: 'National Cybercrime Helpline',
                      value: '1930',
                    ),
                    const SizedBox(height: ScamoraSpacing.sm),
                    const _HelplineRow(
                      icon: Icons.language_rounded,
                      label: 'Official Reporting Portal',
                      value: 'cybercrime.gov.in',
                    ),
                    const SizedBox(height: ScamoraSpacing.sm),
                    Text(
                      'Act within the golden hour: reporting immediately increases the chance of freezing fraudulent fund transfers.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: ScamoraColors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: ScamoraSpacing.lg),
              const _EmergencyGuidanceCard(
                icon: Icons.account_balance_wallet_outlined,
                title: 'Suspected Financial Fraud',
                accentColor: ScamoraColors.dangerRed,
                steps: [
                  '1. Call 1930 immediately or report at cybercrime.gov.in with transaction details.',
                  '2. Contact your bank\'s 24/7 fraud helpline to freeze your account, UPI, or cards.',
                  '3. Record the UTR / transaction reference number, amount, date, and recipient account.',
                  '4. File a written dispute with your bank and keep the complaint acknowledgment.',
                ],
              ),
              const _EmergencyGuidanceCard(
                icon: Icons.lock_reset_rounded,
                title: 'Account Compromise',
                accentColor: ScamoraColors.warningYellow,
                steps: [
                  '1. Change passwords on your email, banking, and social accounts from a clean device.',
                  '2. Enable two-factor authentication (2FA) using an authenticator app.',
                  '3. Log out all active sessions and revoke unfamiliar connected apps or devices.',
                  '4. Uninstall any remote-access or screen-sharing apps if installed during a scam call.',
                ],
              ),
              const _EmergencyGuidanceCard(
                icon: Icons.badge_outlined,
                title: 'Identity Theft',
                accentColor: ScamoraColors.neonCyan,
                steps: [
                  '1. If your mobile loses signal suddenly, contact your telecom provider to block a SIM swap.',
                  '2. Lock your Aadhaar biometrics via the official UIDAI portal or mAadhaar app.',
                  '3. Check your credit report for unauthorized loans or credit inquiries.',
                  '4. File a police / cybercrime report and preserve copies of all forged or misused alerts.',
                ],
              ),
              const _EmergencyGuidanceCard(
                icon: Icons.folder_copy_outlined,
                title: 'Evidence Checklist',
                accentColor: ScamoraColors.emeraldGreen,
                steps: [
                  '• Screenshots of SMS, emails, chats, and caller numbers.',
                  '• Bank statements, UPI transaction IDs, and payment receipts.',
                  '• Exact scammer URLs, social media handles, or app names.',
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HelplineRow extends StatelessWidget {
  const _HelplineRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: ScamoraSpacing.md,
        vertical: ScamoraSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: ScamoraColors.midnightBlack.withValues(alpha: 0.65),
        borderRadius: ScamoraRadius.button,
        border: Border.all(
          color: ScamoraColors.dangerRed.withValues(alpha: 0.45),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: ScamoraColors.white, size: 20),
          const SizedBox(width: ScamoraSpacing.sm),
          Expanded(
            child: Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                color: ScamoraColors.white.withValues(alpha: 0.85),
              ),
            ),
          ),
          Text(
            value,
            style: textTheme.titleMedium?.copyWith(
              color: ScamoraColors.warningYellow,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmergencyGuidanceCard extends StatelessWidget {
  const _EmergencyGuidanceCard({
    required this.icon,
    required this.title,
    required this.accentColor,
    required this.steps,
  });

  final IconData icon;
  final String title;
  final Color accentColor;
  final List<String> steps;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: const EdgeInsets.only(bottom: ScamoraSpacing.md),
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
            ...steps.map(
              (step) => Padding(
                padding: const EdgeInsets.only(bottom: ScamoraSpacing.sm),
                child: Text(
                  step,
                  style: textTheme.bodyMedium?.copyWith(
                    color: ScamoraColors.white.withValues(alpha: 0.88),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
