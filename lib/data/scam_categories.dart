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
    required this.meaning,
    required this.howItWorks,
    required this.warningSigns,
    required this.preventionMethods,
    required this.practicalExample,
  });

  final String id;
  final String title;
  final String description;
  final IconData icon;
  final ScamWarningLevel warningLevel;
  final String meaning;
  final String howItWorks;
  final List<String> warningSigns;
  final List<String> preventionMethods;
  final String practicalExample;
}

/// Official Scamora catalog of 9 scam categories with detailed legal awareness data.
const List<ScamCategory> scamCategories = [
  ScamCategory(
    id: 'online-shopping',
    title: 'Online Shopping Scams',
    description:
        'Fake e-commerce stores, counterfeit listings, and non-delivery traps luring buyers with unrealistic discounts.',
    icon: Icons.shopping_bag_outlined,
    warningLevel: ScamWarningLevel.medium,
    meaning:
        'Online shopping fraud occurs when deceptive sellers or spoofed storefronts collect payment for goods that are counterfeit, defective, or never shipped.',
    howItWorks:
        'Scammers run sponsored ads or lookalike websites offering high-demand electronics or fashion at steep discounts, insist on direct bank transfers or unverified wallets, and vanish once paid.',
    warningSigns: [
      'Prices drastically below market value (e.g. 70-80% off new releases).',
      'Website lacks verifiable physical address, GST/business ID, or return policy.',
      'Seller pressures you to pay outside the platform via direct transfer.',
    ],
    preventionMethods: [
      'Verify the domain name and check independent reviews before purchasing.',
      'Use payment methods with buyer protection or Cash on Delivery for unfamiliar sellers.',
      'Avoid clicking shortened links in unsolicited promotional messages.',
    ],
    practicalExample:
        'A user clicks a social media ad for a flagship phone at 65% off, pays via a direct link, receives a tracking number that never updates, and finds the website deleted two days later.',
  ),
  ScamCategory(
    id: 'upi',
    title: 'UPI Scams',
    description:
        'Fraudulent collect requests, fake QR codes, and screen-sharing tricks used to authorize instant bank debits.',
    icon: Icons.qr_code_scanner_rounded,
    warningLevel: ScamWarningLevel.critical,
    meaning:
        'UPI fraud exploits real-time payment interfaces by tricking victims into entering their UPI PIN to send money while believing they are receiving a refund or payment.',
    howItWorks:
        'Fraudsters send a "Collect Request" or QR code disguised as a cashback or buyer payment, or ask victims to install remote-access apps so they can capture PINs and OTPs.',
    warningSigns: [
      'Someone asks you to enter your UPI PIN or scan a QR code to receive money.',
      'Urgent buyer/seller claims they must verify your account with a small test debit.',
      'Caller instructs you to install screen-sharing software for "refund processing".',
    ],
    preventionMethods: [
      'Remember: entering a UPI PIN is only required to send money, never to receive it.',
      'Read every collect request carefully to check whether it says "Pay" or "Receive".',
      'Never install remote-access apps at the request of unknown callers.',
    ],
    practicalExample:
        'An online marketplace buyer sends a QR code claiming the seller must scan it and enter their PIN to receive the item payment; instead, the seller\'s account is debited immediately.',
  ),
  ScamCategory(
    id: 'phishing',
    title: 'Phishing Scams',
    description:
        'Deceptive emails, SMS links, and spoofed login pages impersonating trusted services to steal credentials.',
    icon: Icons.phishing_outlined,
    warningLevel: ScamWarningLevel.critical,
    meaning:
        'Phishing is a social engineering attack where criminals impersonate trusted organizations via email, SMS, or messaging apps to harvest passwords, OTPs, or card details.',
    howItWorks:
        'Victims receive an urgent alert about account suspension, failed delivery, or prize eligibility containing a lookalike link that captures credentials on a fake login page.',
    warningSigns: [
      'Mismatched sender email domains or misspelled URLs (e.g. "bank-secure-login.xyz").',
      'Urgent threats of account closure or legal penalty within 24 hours.',
      'Requests for passwords, PINs, or full card numbers via a web link.',
    ],
    preventionMethods: [
      'Navigate to official apps or type known URLs directly instead of clicking links.',
      'Enable multi-factor authentication (MFA) on email and financial accounts.',
      'Inspect the sender address and hover over links before interacting.',
    ],
    practicalExample:
        'An SMS warns that a parcel cannot be delivered without a small address-update fee; the link opens a spoofed postal page that records the user\'s debit card and OTP.',
  ),
  ScamCategory(
    id: 'job',
    title: 'Job Scams',
    description:
        'Fake work-from-home offers, upfront registration fee demands, and task-based prepayment schemes.',
    icon: Icons.work_outline_rounded,
    warningLevel: ScamWarningLevel.high,
    meaning:
        'Employment scams target job seekers with fake offers, demanding upfront fees for training, equipment, or "task deposits" in exchange for promised high salaries.',
    howItWorks:
        'Scammers contact candidates via messaging apps offering easy remote tasks (like rating products), pay a tiny initial reward to build trust, then demand escalating deposits to unlock larger payouts.',
    warningSigns: [
      'Job offer arrives without a formal interview or from a free personal email.',
      'Employer asks for registration fees, security deposits, or prepaid task funds.',
      'Promises of unusually high daily earnings for minimal effort.',
    ],
    preventionMethods: [
      'Verify the company\'s official careers page and recruiter email domain.',
      'Never pay money to get a job or unlock earned wages.',
      'Refuse to share bank logins or act as a money mule for "payment processing".',
    ],
    practicalExample:
        'A graduate is added to a messaging group offering daily payouts for liking videos; after earning a small amount, they are asked to deposit larger sums for "VIP tasks" and lose their funds.',
  ),
  ScamCategory(
    id: 'investment',
    title: 'Investment Scams',
    description:
        'Unregulated trading apps, guaranteed-return crypto schemes, and Ponzi traps promising rapid profits.',
    icon: Icons.trending_up_rounded,
    warningLevel: ScamWarningLevel.critical,
    meaning:
        'Investment fraud lures victims into fake trading platforms, Ponzi schemes, or unregistered crypto pools promising guaranteed, risk-free high returns.',
    howItWorks:
        'Scammers showcase fabricated profit dashboards in a custom app, allow one small withdrawal to establish credibility, then block withdrawals or demand "tax fees" when larger sums are invested.',
    warningSigns: [
      'Guaranteed high returns with "zero risk" or daily fixed profits.',
      'Trading app is not listed on official app stores or regulated by financial authorities.',
      'Pressure to recruit friends or pay extra "unlock/tax" fees before withdrawing.',
    ],
    preventionMethods: [
      'Verify whether the broker or advisor is registered with financial regulators.',
      'Be skeptical of unsolicited investment tips from social media groups.',
      'Never transfer investment capital to personal bank accounts.',
    ],
    practicalExample:
        'A victim joins a VIP stock-tips group, installs an APK trading app showing rapid paper gains, deposits savings, and is locked out when attempting to withdraw.',
  ),
  ScamCategory(
    id: 'lottery',
    title: 'Lottery Scams',
    description:
        'Unsolicited prize notifications demanding processing fees, taxes, or bank details to claim non-existent winnings.',
    icon: Icons.confirmation_number_outlined,
    warningLevel: ScamWarningLevel.medium,
    meaning:
        'Lottery and sweepstakes scams falsely notify victims that they have won a large cash prize or vehicle, then extract money through fake processing, customs, or tax charges.',
    howItWorks:
        'Victims receive a call, letter, or message congratulating them on winning a draw they never entered, followed by repeated demands for advance fees to release the prize.',
    warningSigns: [
      'Notification of winning a contest or lottery you never entered.',
      'Requirement to pay taxes, legal fees, or courier charges upfront.',
      'Requests for sensitive identity documents or bank credentials to "verify" eligibility.',
    ],
    preventionMethods: [
      'Legitimate lotteries never require advance fees to release winnings.',
      'Ignore and block unsolicited prize messages.',
      'Never share identity documents or banking details with unknown prize agents.',
    ],
    practicalExample:
        'A user receives a message claiming their mobile number won a luxury car and is asked to transfer a "registration fee" before delivery.',
  ),
  ScamCategory(
    id: 'social-media',
    title: 'Social Media Scams',
    description:
        'Compromised friend accounts, fake giveaways, romance manipulation, and impersonation profiles.',
    icon: Icons.share_outlined,
    warningLevel: ScamWarningLevel.high,
    meaning:
        'Social media scams exploit personal trust and public profile data through hijacked accounts, fake giveaways, or emotional manipulation to obtain money or account access.',
    howItWorks:
        'Attackers clone or compromise a friend\'s profile to ask for an emergency loan, or run fake celebrity giveaways that ask users to send a small verification payment or click phishing links.',
    warningSigns: [
      'A friend suddenly messages asking for urgent money via an unfamiliar account or UPI.',
      'Giveaway pages asking for bank details or a "verification fee".',
      'New romantic contacts who avoid video calls and quickly request financial help.',
    ],
    preventionMethods: [
      'Confirm emergency money requests from friends via a direct phone call.',
      'Enable two-factor authentication and lock down profile privacy settings.',
      'Report impersonation accounts directly on the platform.',
    ],
    practicalExample:
        'A hijacked friend\'s account messages a user claiming they are stranded at an airport and need an urgent transfer, which goes straight to a scammer\'s account.',
  ),
  ScamCategory(
    id: 'banking',
    title: 'Banking Scams',
    description:
        'Fake KYC update calls, card skimming, and impersonated bank support agents seeking OTPs or PINs.',
    icon: Icons.account_balance_outlined,
    warningLevel: ScamWarningLevel.critical,
    meaning:
        'Banking fraud involves criminals impersonating bank officials or using technical tampering to gain unauthorized access to bank accounts, debit/credit cards, or net banking.',
    howItWorks:
        'Scammers call claiming your KYC has expired or your card is blocked, then coax you into reading out an OTP or clicking a fake KYC update link.',
    warningSigns: [
      'Caller claims your bank account will be frozen today unless you update KYC via phone.',
      'Requests for CVV, ATM PIN, net-banking password, or OTP.',
      'Unsolicited customer-care numbers found via unverified search ads.',
    ],
    preventionMethods: [
      'Banks never ask for OTPs, PINs, or passwords over calls or links.',
      'Only call customer support numbers printed on the back of your card or official bank app.',
      'Set transaction limits and enable instant SMS/app alerts for all debits.',
    ],
    practicalExample:
        'A caller posing as a bank manager warns of an expired KYC and asks for the OTP sent to the customer\'s phone; sharing it results in an immediate net-banking transfer.',
  ),
  ScamCategory(
    id: 'identity-theft',
    title: 'Identity Theft Scams',
    description:
        'Unauthorized use of government IDs, SIM swapping, and leaked personal data to open accounts or loans.',
    icon: Icons.badge_outlined,
    warningLevel: ScamWarningLevel.high,
    meaning:
        'Identity theft occurs when criminals acquire and misuse your personal identifiers—such as national IDs, tax numbers, or mobile SIMs—to commit fraud or take loans in your name.',
    howItWorks:
        'Attackers gather leaked data or trick victims into uploading ID photos on fake verification portals, then use those documents to pass KYC checks for unauthorized loans or SIM swaps.',
    warningSigns: [
      'Sudden loss of mobile network signal (possible SIM-swap attack).',
      'Notifications for loan inquiries, credit cards, or accounts you did not open.',
      'Unfamiliar activity on credit reports or tax portals.',
    ],
    preventionMethods: [
      'Lock biometrics or add PINs to SIM cards and government ID portals where available.',
      'Review credit reports periodically for unauthorized accounts.',
      'Share masked ID copies and add purpose/date watermarks when submitting KYC.',
    ],
    practicalExample:
        'A victim uploads an unmasked ID photo to a fake rental listing; weeks later, they receive collection notices for an instant loan opened using their identity.',
  ),
];
