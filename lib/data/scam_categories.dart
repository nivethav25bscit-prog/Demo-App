import 'package:material_ui/material_ui.dart';
import 'package:scamora/theme/theme.dart';

enum ScamWarningLevel {
  critical,
  high,
  medium,
}

extension ScamWarningLevelX on ScamWarningLevel {
  String get label => switch (this) {
        ScamWarningLevel.critical => 'CRITICAL',
        ScamWarningLevel.high => 'HIGH',
        ScamWarningLevel.medium => 'MEDIUM',
      };

  Color get color => switch (this) {
        ScamWarningLevel.critical => ScamoraColors.dangerRed,
        ScamWarningLevel.high => ScamoraColors.warningYellow,
        ScamWarningLevel.medium => ScamoraColors.skyBlue,
      };
}

class ScamCategory {
  const ScamCategory({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.warningLevel,
  });

  final String id;
  final String title;
  final String description;
  final IconData icon;
  final ScamWarningLevel warningLevel;
}

/// Official Scamora catalog of 9 scam categories.
const List<ScamCategory> scamCategories = [
  ScamCategory(
    id: 'online-shopping',
    title: 'Online Shopping Scams',
    description:
        'Fake e-commerce stores, counterfeit listings, and non-delivery traps luring buyers with unrealistic discounts.',
    icon: Icons.shopping_bag_outlined,
    warningLevel: ScamWarningLevel.medium,
  ),
  ScamCategory(
    id: 'upi',
    title: 'UPI Scams',
    description:
        'Fraudulent collect requests, fake QR codes, and screen-sharing tricks used to authorize instant bank debits.',
    icon: Icons.qr_code_scanner_rounded,
    warningLevel: ScamWarningLevel.critical,
  ),
  ScamCategory(
    id: 'phishing',
    title: 'Phishing Scams',
    description:
        'Deceptive emails, SMS links, and spoofed login pages impersonating trusted services to steal credentials.',
    icon: Icons.phishing_outlined,
    warningLevel: ScamWarningLevel.critical,
  ),
  ScamCategory(
    id: 'job',
    title: 'Job Scams',
    description:
        'Fake work-from-home offers, upfront registration fee demands, and task-based prepayment schemes.',
    icon: Icons.work_outline_rounded,
    warningLevel: ScamWarningLevel.high,
  ),
  ScamCategory(
    id: 'investment',
    title: 'Investment Scams',
    description:
        'Unregulated trading apps, guaranteed-return crypto schemes, and Ponzi traps promising rapid profits.',
    icon: Icons.trending_up_rounded,
    warningLevel: ScamWarningLevel.critical,
  ),
  ScamCategory(
    id: 'lottery',
    title: 'Lottery Scams',
    description:
        'Unsolicited prize notifications demanding processing fees, taxes, or bank details to claim non-existent winnings.',
    icon: Icons.confirmation_number_outlined,
    warningLevel: ScamWarningLevel.medium,
  ),
  ScamCategory(
    id: 'social-media',
    title: 'Social Media Scams',
    description:
        'Compromised friend accounts, fake giveaways, romance manipulation, and impersonation profiles.',
    icon: Icons.share_outlined,
    warningLevel: ScamWarningLevel.high,
  ),
  ScamCategory(
    id: 'banking',
    title: 'Banking Scams',
    description:
        'Fake KYC update calls, card skimming, and impersonated bank support agents seeking OTPs or PINs.',
    icon: Icons.account_balance_outlined,
    warningLevel: ScamWarningLevel.critical,
  ),
  ScamCategory(
    id: 'identity-theft',
    title: 'Identity Theft Scams',
    description:
        'Unauthorized use of government IDs, SIM swapping, and leaked personal data to open accounts or loans.',
    icon: Icons.badge_outlined,
    warningLevel: ScamWarningLevel.high,
  ),
];
