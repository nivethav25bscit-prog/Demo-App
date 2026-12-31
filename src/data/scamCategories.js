/**
 * Scamora Scam Categories & Legal Awareness Data
 * Covers 9 core scam types with titles, descriptions, icons, and warning levels.
 */

export const WARNING_LEVELS = {
  CRITICAL: 'critical',
  HIGH: 'high',
  MEDIUM: 'medium',
};

export const scamCategories = [
  {
    id: 'online-shopping',
    title: 'Online Shopping Scams',
    description:
      'Fake e-commerce stores, counterfeit listings, and non-delivery traps luring buyers with unrealistic discounts.',
    icon: 'shopping-bag',
    warningLevel: WARNING_LEVELS.MEDIUM,
  },
  {
    id: 'upi',
    title: 'UPI Scams',
    description:
      'Fraudulent collect requests, fake QR codes, and screen-sharing tricks used to authorize instant bank debits.',
    icon: 'qr-code-scanner',
    warningLevel: WARNING_LEVELS.CRITICAL,
  },
  {
    id: 'phishing',
    title: 'Phishing Scams',
    description:
      'Deceptive emails, SMS links, and spoofed login pages impersonating trusted services to steal credentials.',
    icon: 'phishing',
    warningLevel: WARNING_LEVELS.CRITICAL,
  },
  {
    id: 'job',
    title: 'Job Scams',
    description:
      'Fake work-from-home offers, upfront registration fee demands, and task-based prepayment schemes.',
    icon: 'work-outline',
    warningLevel: WARNING_LEVELS.HIGH,
  },
  {
    id: 'investment',
    title: 'Investment Scams',
    description:
      'Unregulated trading apps, guaranteed-return crypto schemes, and Ponzi traps promising rapid profits.',
    icon: 'trending-up',
    warningLevel: WARNING_LEVELS.CRITICAL,
  },
  {
    id: 'lottery',
    title: 'Lottery Scams',
    description:
      'Unsolicited prize notifications demanding processing fees, taxes, or bank details to claim non-existent winnings.',
    icon: 'confirmation-number',
    warningLevel: WARNING_LEVELS.MEDIUM,
  },
  {
    id: 'social-media',
    title: 'Social Media Scams',
    description:
      'Compromised friend accounts, fake giveaways, romance manipulation, and impersonation profiles.',
    icon: 'share',
    warningLevel: WARNING_LEVELS.HIGH,
  },
  {
    id: 'banking',
    title: 'Banking Scams',
    description:
      'Fake KYC update calls, card skimming, and impersonated bank support agents seeking OTPs or PINs.',
    icon: 'account-balance',
    warningLevel: WARNING_LEVELS.CRITICAL,
  },
  {
    id: 'identity-theft',
    title: 'Identity Theft Scams',
    description:
      'Unauthorized use of government IDs, SIM swapping, and leaked personal data to open accounts or loans.',
    icon: 'badge',
    warningLevel: WARNING_LEVELS.HIGH,
  },
];

export default scamCategories;
