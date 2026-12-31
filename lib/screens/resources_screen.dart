import 'package:material_ui/material_ui.dart';
import 'package:scamora/i18n/app_localizations.dart';
import 'package:scamora/services/bookmarks_service.dart';
import 'package:scamora/theme/theme.dart';

class ResourceEntry {
  const ResourceEntry({
    required this.sectionTitle,
    required this.title,
    required this.description,
    this.reference,
  });

  final String sectionTitle;
  final String title;
  final String description;
  final String? reference;
}

const List<ResourceEntry> allSafetyResources = [
  // Cybersecurity Awareness
  ResourceEntry(
    sectionTitle: 'Cybersecurity Awareness',
    title: 'Cyber Swachhta Kendra',
    description:
        'Government botnet cleaning and malware analysis center offering free security tools.',
    reference: 'csk.gov.in',
  ),
  ResourceEntry(
    sectionTitle: 'Cybersecurity Awareness',
    title: 'CERT-In Security Advisories',
    description:
        'Indian Computer Emergency Response Team alerts on latest phishing campaigns and vulnerabilities.',
    reference: 'cert-in.org.in',
  ),
  ResourceEntry(
    sectionTitle: 'Cybersecurity Awareness',
    title: 'RBI Sachet & Kehta Hai',
    description:
        'Reserve Bank of India public awareness guides on safe digital payments and unauthorized schemes.',
    reference: 'rbi.org.in',
  ),
  // Reporting Information
  ResourceEntry(
    sectionTitle: 'Reporting Information',
    title: 'National Cybercrime Helpline',
    description:
        'Call immediately for financial fraud to help freeze suspicious fund transfers.',
    reference: 'Dial 1930',
  ),
  ResourceEntry(
    sectionTitle: 'Reporting Information',
    title: 'National Cybercrime Reporting Portal',
    description:
        'Submit online complaints for financial, social media, and identity-related cybercrimes.',
    reference: 'cybercrime.gov.in',
  ),
  ResourceEntry(
    sectionTitle: 'Reporting Information',
    title: 'Chakshu (Sanchar Saathi)',
    description:
        'Report suspected fraud calls, SMS, or WhatsApp messages impersonating banks or officials.',
    reference: 'sancharsaathi.gov.in',
  ),
  // Safety Guidelines
  ResourceEntry(
    sectionTitle: 'Safety Guidelines',
    title: 'Verify Before You Pay',
    description:
        'Confirm UPI IDs, merchant names, and never enter your UPI PIN to receive money.',
  ),
  ResourceEntry(
    sectionTitle: 'Safety Guidelines',
    title: 'Lock Down Accounts',
    description:
        'Use unique passwords, enable two-factor authentication, and review active login sessions.',
  ),
  ResourceEntry(
    sectionTitle: 'Safety Guidelines',
    title: 'Protect Personal Documents',
    description:
        'Share masked ID copies with purpose watermarks and avoid uploading IDs to unverified links.',
  ),
  // Useful Official Links
  ResourceEntry(
    sectionTitle: 'Useful Official Links',
    title: 'UIDAI Aadhaar Lock / Unlock',
    description: 'Lock your Aadhaar biometrics when not in use.',
    reference: 'myaadhaar.uidai.gov.in',
  ),
  ResourceEntry(
    sectionTitle: 'Useful Official Links',
    title: 'NPCI UPI Safety Guidelines',
    description:
        'Official guidance on safe UPI transactions and dispute resolution.',
    reference: 'npci.org.in',
  ),
  ResourceEntry(
    sectionTitle: 'Useful Official Links',
    title: 'Consumer Helpline',
    description: 'Report e-commerce fraud and unfair online trade practices.',
    reference: 'consumerhelpline.gov.in',
  ),
];

/// Screen containing trusted cybersecurity awareness resources, reporting
/// information, safety guidelines, useful official links, and live search.
class ResourcesScreen extends StatefulWidget {
  const ResourcesScreen({super.key});

  @override
  State<ResourcesScreen> createState() => _ResourcesScreenState();
}

class _ResourcesScreenState extends State<ResourcesScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ResourceEntry> _entriesForSection(String sectionTitle) {
    final query = _searchQuery.trim().toLowerCase();
    return allSafetyResources.where((entry) {
      if (entry.sectionTitle != sectionTitle) {
        return false;
      }
      if (query.isEmpty) {
        return true;
      }
      return entry.title.toLowerCase().contains(query) ||
          entry.description.toLowerCase().contains(query) ||
          (entry.reference?.toLowerCase().contains(query) ?? false);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.instance;

    return ListenableBuilder(
      listenable: l10n,
      builder: (context, _) {
        final awareness = _entriesForSection('Cybersecurity Awareness');
        final reporting = _entriesForSection('Reporting Information');
        final guidelines = _entriesForSection('Safety Guidelines');
        final links = _entriesForSection('Useful Official Links');
        final hasAny = awareness.isNotEmpty ||
            reporting.isNotEmpty ||
            guidelines.isNotEmpty ||
            links.isNotEmpty;

        return Scaffold(
          backgroundColor: ScamoraColors.midnightBlack,
          appBar: AppBar(
            title: Text(l10n.text('resourcesTitle')),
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
                    l10n.text('resourcesHubTitle'),
                    style: textTheme.headlineMedium,
                  ),
                  const SizedBox(height: ScamoraSpacing.xs),
                  Text(
                    l10n.text('resourcesHubSubtitle'),
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: ScamoraSpacing.md),
                  TextField(
                    controller: _searchController,
                    style: const TextStyle(color: ScamoraColors.white),
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: l10n.text('resourcesSearchHint'),
                      hintStyle: TextStyle(
                        color: ScamoraColors.white.withValues(alpha: 0.45),
                      ),
                      filled: true,
                      fillColor: ScamoraColors.deepNavy.withValues(alpha: 0.9),
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: ScamoraColors.neonCyan,
                      ),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() {
                                  _searchQuery = '';
                                });
                              },
                              icon: const Icon(
                                Icons.close_rounded,
                                color: ScamoraColors.skyBlue,
                              ),
                              tooltip: 'Clear search',
                            )
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: ScamoraRadius.button,
                        borderSide: BorderSide(
                          color: ScamoraColors.electricBlue.withValues(alpha: 0.55),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: ScamoraRadius.button,
                        borderSide: BorderSide(
                          color: ScamoraColors.electricBlue.withValues(alpha: 0.55),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: ScamoraRadius.button,
                        borderSide: const BorderSide(
                          color: ScamoraColors.neonCyan,
                          width: 1.6,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: ScamoraSpacing.lg),
                  if (!hasAny)
                    Container(
                      padding: const EdgeInsets.all(ScamoraSpacing.md),
                      decoration: BoxDecoration(
                        color: ScamoraColors.deepNavy,
                        borderRadius: ScamoraRadius.card,
                        border: Border.all(
                          color: ScamoraColors.electricBlue.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Text(
                        l10n.text('noMatches'),
                        style: textTheme.bodyMedium,
                      ),
                    ),
                  if (awareness.isNotEmpty)
                    _ResourceSection(
                      icon: Icons.security_outlined,
                      title: 'Cybersecurity Awareness',
                      accentColor: ScamoraColors.neonCyan,
                      entries: awareness,
                    ),
                  if (reporting.isNotEmpty)
                    _ResourceSection(
                      icon: Icons.report_gmailerrorred_outlined,
                      title: 'Reporting Information',
                      accentColor: ScamoraColors.dangerRed,
                      entries: reporting,
                    ),
                  if (guidelines.isNotEmpty)
                    _ResourceSection(
                      icon: Icons.verified_user_outlined,
                      title: 'Safety Guidelines',
                      accentColor: ScamoraColors.emeraldGreen,
                      entries: guidelines,
                    ),
                  if (links.isNotEmpty)
                    _ResourceSection(
                      icon: Icons.link_rounded,
                      title: 'Useful Official Links',
                      accentColor: ScamoraColors.skyBlue,
                      entries: links,
                    ),
                ],
              ),
            ),
          ),
        );
      },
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
  final List<ResourceEntry> entries;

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
