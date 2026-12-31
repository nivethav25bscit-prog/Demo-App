import 'package:material_ui/material_ui.dart';
import 'package:scamora/services/bookmarks_service.dart';
import 'package:scamora/theme/theme.dart';

class _ResourceEntry {
  const _ResourceEntry({
    required this.title,
    required this.description,
    this.reference,
  });

  final String title;
  final String description;
  final String? reference;
}

/// Screen containing trusted cybersecurity awareness resources, reporting
/// information, safety guidelines, and useful official links.
class ResourcesScreen extends StatelessWidget {
  const ResourcesScreen({super.key});

  static const List<_ResourceEntry> _awarenessResources = [
    _ResourceEntry(
      title: 'Cyber Swachhta Kendra',
      description:
          'Government botnet cleaning and malware analysis center offering free security tools.',
      reference: 'csk.gov.in',
    ),
    _ResourceEntry(
      title: 'CERT-In Security Advisories',
      description:
          'Indian Computer Emergency Response Team alerts on latest phishing campaigns and vulnerabilities.',
      reference: 'cert-in.org.in',
    ),
    _ResourceEntry(
      title: 'RBI Sachet & Kehta Hai',
      description:
          'Reserve Bank of India public awareness guides on safe digital payments and unauthorized schemes.',
      reference: 'rbi.org.in',
    ),
  ];

  static const List<_ResourceEntry> _reportingInfo = [
    _ResourceEntry(
      title: 'National Cybercrime Helpline',
      description:
          'Call immediately for financial fraud to help freeze suspicious fund transfers.',
      reference: 'Dial 1930',
    ),
    _ResourceEntry(
      title: 'National Cybercrime Reporting Portal',
      description:
          'Submit online complaints for financial, social media, and identity-related cybercrimes.',
      reference: 'cybercrime.gov.in',
    ),
    _ResourceEntry(
      title: 'Chakshu (Sanchar Saathi)',
      description:
          'Report suspected fraud calls, SMS, or WhatsApp messages impersonating banks or officials.',
      reference: 'sancharsaathi.gov.in',
    ),
  ];

  static const List<_ResourceEntry> _safetyGuidelines = [
    _ResourceEntry(
      title: 'Verify Before You Pay',
      description:
          'Confirm UPI IDs, merchant names, and never enter your UPI PIN to receive money.',
    ),
    _ResourceEntry(
      title: 'Lock Down Accounts',
      description:
          'Use unique passwords, enable two-factor authentication, and review active login sessions.',
    ),
    _ResourceEntry(
      title: 'Protect Personal Documents',
      description:
          'Share masked ID copies with purpose watermarks and avoid uploading IDs to unverified links.',
    ),
  ];

  static const List<_ResourceEntry> _officialLinks = [
    _ResourceEntry(
      title: 'UIDAI Aadhaar Lock / Unlock',
      description: 'Lock your Aadhaar biometrics when not in use.',
      reference: 'myaadhaar.uidai.gov.in',
    ),
    _ResourceEntry(
      title: 'NPCI UPI Safety Guidelines',
      description: 'Official guidance on safe UPI transactions and dispute resolution.',
      reference: 'npci.org.in',
    ),
    _ResourceEntry(
      title: 'Consumer Helpline',
      description: 'Report e-commerce fraud and unfair online trade practices.',
      reference: 'consumerhelpline.gov.in',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: const Text('Safety Resources'),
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
                'Trusted Safety Hub',
                style: textTheme.headlineMedium,
              ),
              const SizedBox(height: ScamoraSpacing.xs),
              Text(
                'Verified cybersecurity awareness portals, reporting channels, and safety guidelines.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: ScamoraSpacing.lg),
              const _ResourceSection(
                icon: Icons.security_outlined,
                title: 'Cybersecurity Awareness',
                accentColor: ScamoraColors.neonCyan,
                entries: _awarenessResources,
              ),
              const _ResourceSection(
                icon: Icons.report_gmailerrorred_outlined,
                title: 'Reporting Information',
                accentColor: ScamoraColors.dangerRed,
                entries: _reportingInfo,
              ),
              const _ResourceSection(
                icon: Icons.verified_user_outlined,
                title: 'Safety Guidelines',
                accentColor: ScamoraColors.emeraldGreen,
                entries: _safetyGuidelines,
              ),
              const _ResourceSection(
                icon: Icons.link_rounded,
                title: 'Useful Official Links',
                accentColor: ScamoraColors.skyBlue,
                entries: _officialLinks,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResourceSection extends StatelessWidget {
  const _ResourceSection({
    required this.icon,
    required this.title,
    required this.accentColor,
    required this.entries,
  });

  final IconData icon;
  final String title;
  final Color accentColor;
  final List<_ResourceEntry> entries;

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
            ...entries.map(
              (entry) => Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: ScamoraSpacing.sm),
                padding: const EdgeInsets.all(ScamoraSpacing.sm + 4),
                decoration: BoxDecoration(
                  color: ScamoraColors.midnightBlack.withValues(alpha: 0.55),
                  borderRadius: ScamoraRadius.button,
                  border: Border.all(
                    color: accentColor.withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            entry.title,
                            style: textTheme.titleMedium?.copyWith(fontSize: 15),
                          ),
                        ),
                        if (entry.reference != null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: ScamoraSpacing.sm,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: accentColor.withValues(alpha: 0.16),
                              borderRadius: ScamoraRadius.chip,
                            ),
                            child: Text(
                              entry.reference!,
                              style: textTheme.labelMedium?.copyWith(
                                color: accentColor,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ListenableBuilder(
                          listenable: BookmarksService.instance,
                          builder: (context, _) {
                            final articleId = 'article_${entry.title}';
                            final saved = BookmarksService.instance
                                .isBookmarked(articleId);
                            return IconButton(
                              visualDensity: VisualDensity.compact,
                              onPressed: () {
                                BookmarksService.instance.toggle(
                                  BookmarkItem(
                                    id: articleId,
                                    type: BookmarkType.article,
                                    title: entry.title,
                                    subtitle: entry.description,
                                  ),
                                );
                              },
                              icon: Icon(
                                saved
                                    ? Icons.bookmark_rounded
                                    : Icons.bookmark_border_rounded,
                                color: accentColor,
                                size: 20,
                              ),
                              tooltip: saved
                                  ? 'Remove bookmark'
                                  : 'Bookmark resource',
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: ScamoraSpacing.xs),
                    Text(
                      entry.description,
                      style: textTheme.bodyMedium?.copyWith(
                        color: ScamoraColors.white.withValues(alpha: 0.82),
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
