import 'package:material_ui/material_ui.dart';
import 'package:scamora/theme/theme.dart';

class ScamExampleItem {
  const ScamExampleItem({
    required this.category,
    required this.title,
    required this.channel,
    required this.sampleMessage,
    required this.warningSigns,
    required this.safeAction,
    required this.accentColor,
    required this.icon,
  });

  final String category;
  final String title;
  final String channel;
  final String sampleMessage;
  final List<String> warningSigns;
  final String safeAction;
  final Color accentColor;
  final IconData icon;
}

const List<ScamExampleItem> scamExamplesData = [
  ScamExampleItem(
    category: 'Fraudulent Message',
    title: 'Fake Bank KYC Suspension SMS',
    channel: 'SMS Alert',
    sampleMessage:
        '"URGENT: Your bank account will be blocked in 2 hours due to pending KYC. Update immediately at http://bank-kyc-verify-now.xyz or lose access."',
    warningSigns: [
      'Creates panic with a strict 2-hour deadline.',
      'Uses an unofficial ".xyz" domain instead of the bank\'s real domain.',
      'Asks you to click an unverified link to submit personal details.',
    ],
    safeAction:
        'Delete the SMS and check your KYC status only inside your official banking app.',
    accentColor: ScamoraColors.dangerRed,
    icon: Icons.sms_failed_outlined,
  ),
  ScamExampleItem(
    category: 'Fake Job Offer',
    title: 'Prepaid Task & Registration Fee Offer',
    channel: 'Messaging App',
    sampleMessage:
        '"Congratulations! Earn ₹4,500/day rating products from home. No interview needed. Pay ₹1,999 refundable registration fee to activate your ID."',
    warningSigns: [
      'Promises high daily pay for minimal effort with zero interview.',
      'Demands an upfront "registration" or "activation" fee.',
      'Sent from an unverified personal number or free email account.',
    ],
    safeAction:
        'Never pay money to get a job. Verify openings on the company\'s official careers page.',
    accentColor: ScamoraColors.warningYellow,
    icon: Icons.work_off_outlined,
  ),
  ScamExampleItem(
    category: 'Suspicious Link',
    title: 'Lookalike Parcel Delivery Link',
    channel: 'Email / SMS',
    sampleMessage:
        '"Your package is held at customs. Confirm your address and pay ₹25 redelivery fee here: https://post-track-id88.com/confirm"',
    warningSigns: [
      'Lookalike URL mimics a courier service without the official domain.',
      'Requests card details or OTP for a tiny "redelivery fee" to steal full credentials.',
      'No matching order or tracking ID in your actual shopping history.',
    ],
    safeAction:
        'Track deliveries directly on the shopping platform or official courier website.',
    accentColor: ScamoraColors.neonCyan,
    icon: Icons.link_off_rounded,
  ),
  ScamExampleItem(
    category: 'Payment Request',
    title: 'QR Code & Collect Request Trap',
    channel: 'UPI App',
    sampleMessage:
        '"I am buying your sofa! Scan this QR code and enter your UPI PIN to receive ₹12,000 advance payment into your account right now."',
    warningSigns: [
      'Claims you must scan a QR code or enter your PIN to RECEIVE money.',
      'Pressures you to act quickly while staying on a phone call.',
      'Sends a "Collect Request" disguised as a refund or advance.',
    ],
    safeAction:
        'Decline the request immediately. Entering a UPI PIN only sends money out.',
    accentColor: ScamoraColors.skyBlue,
    icon: Icons.qr_code_2_rounded,
  ),
];

/// Educational screen showing realistic scam examples and their warning signs.
class ScamExamplesScreen extends StatelessWidget {
  const ScamExamplesScreen({
    super.key,
    this.examples = scamExamplesData,
  });

  final List<ScamExampleItem> examples;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: const Text('Real-Life Scam Examples'),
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
                'Spot the Red Flags',
                style: textTheme.headlineMedium,
              ),
              const SizedBox(height: ScamoraSpacing.xs),
              Text(
                'Study realistic scam messages, fake job offers, suspicious links, and payment traps.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: ScamoraSpacing.lg),
              ...examples.map((item) => _ExampleCard(item: item)),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExampleCard extends StatelessWidget {
  const _ExampleCard({required this.item});

  final ScamExampleItem item;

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
                    color: item.accentColor.withValues(alpha: 0.15),
                    borderRadius: ScamoraRadius.button,
                  ),
                  child: Icon(item.icon, color: item.accentColor, size: 22),
                ),
                const SizedBox(width: ScamoraSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.category.toUpperCase(),
                        style: textTheme.labelMedium?.copyWith(
                          color: item.accentColor,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.0,
                        ),
                      ),
                      Text(
                        item.title,
                        style: textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: ScamoraSpacing.sm,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: ScamoraColors.midnightBlack.withValues(alpha: 0.5),
                    borderRadius: ScamoraRadius.chip,
                  ),
                  child: Text(
                    item.channel,
                    style: textTheme.labelMedium?.copyWith(
                      color: ScamoraColors.skyBlue,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: ScamoraSpacing.md),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(ScamoraSpacing.md),
              decoration: BoxDecoration(
                color: ScamoraColors.midnightBlack.withValues(alpha: 0.65),
                borderRadius: ScamoraRadius.button,
                border: Border.all(
                  color: item.accentColor.withValues(alpha: 0.45),
                ),
              ),
              child: Text(
                item.sampleMessage,
                style: textTheme.bodyMedium?.copyWith(
                  color: ScamoraColors.white.withValues(alpha: 0.92),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            const SizedBox(height: ScamoraSpacing.md),
            Text(
              'Warning Signs',
              style: textTheme.titleMedium?.copyWith(
                fontSize: 15,
                color: ScamoraColors.warningYellow,
              ),
            ),
            const SizedBox(height: ScamoraSpacing.xs),
            ...item.warningSigns.map(
              (sign) => Padding(
                padding: const EdgeInsets.only(bottom: ScamoraSpacing.xs),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 3),
                      child: Icon(
                        Icons.warning_amber_rounded,
                        size: 16,
                        color: ScamoraColors.warningYellow,
                      ),
                    ),
                    const SizedBox(width: ScamoraSpacing.sm),
                    Expanded(
                      child: Text(
                        sign,
                        style: textTheme.bodyMedium?.copyWith(
                          color: ScamoraColors.white.withValues(alpha: 0.85),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: ScamoraSpacing.sm),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Icon(
                    Icons.verified_user_outlined,
                    size: 16,
                    color: ScamoraColors.emeraldGreen,
                  ),
                ),
                const SizedBox(width: ScamoraSpacing.sm),
                Expanded(
                  child: Text(
                    'Safe Action: ${item.safeAction}',
                    style: textTheme.bodyMedium?.copyWith(
                      color: ScamoraColors.emeraldGreen,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
