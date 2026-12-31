import 'package:material_ui/material_ui.dart';
import 'package:scamora/data/scam_categories.dart';
import 'package:scamora/i18n/app_localizations.dart';
import 'package:scamora/navigation/app_router.dart';
import 'package:scamora/screens/resources_screen.dart';
import 'package:scamora/services/auth_service.dart';
import 'package:scamora/services/bookmarks_service.dart';
import 'package:scamora/services/learning_progress_service.dart';
import 'package:scamora/theme/theme.dart';
import 'package:scamora/widgets/learning_progress_card.dart';
import 'package:scamora/widgets/scam_category_card.dart';
import 'package:scamora/widgets/scamora_state_views.dart';

/// Scamora Legal Awareness Dashboard (AppStack home screen).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.userLabel});

  final String? userLabel;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ScamCategory> get _filteredCategories {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) {
      return scamCategories;
    }
    return scamCategories
        .where(
          (item) =>
              item.title.toLowerCase().contains(query) ||
              item.description.toLowerCase().contains(query),
        )
        .toList();
  }

  List<ResourceEntry> get _filteredResources {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) {
      return const [];
    }
    return allSafetyResources
        .where(
          (entry) =>
              entry.title.toLowerCase().contains(query) ||
              entry.description.toLowerCase().contains(query) ||
              (entry.reference?.toLowerCase().contains(query) ?? false),
        )
        .toList();
  }

  void _openCategory(ScamCategory category) {
    AppRouter.toCategoryDetail(context, category);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.instance;
    final displayName = widget.userLabel?.trim().isNotEmpty == true
        ? widget.userLabel!.trim()
        : 'Defender';
    final visibleCategories = _filteredCategories;
    final matchingResources = _filteredResources;

    return ListenableBuilder(
      listenable: l10n,
      builder: (context, _) => Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(
              Icons.shield_outlined,
              color: ScamoraColors.emeraldGreen,
              size: 22,
            ),
            const SizedBox(width: ScamoraSpacing.sm),
            Text(
              'SCAMORA',
              style: textTheme.titleMedium?.copyWith(
                letterSpacing: 2,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        actions: [
          PopupMenuButton<AppLanguage>(
            tooltip: 'Select Language',
            icon: const Icon(Icons.translate_rounded),
            color: ScamoraColors.deepNavy,
            onSelected: l10n.setLanguage,
            itemBuilder: (context) => AppLanguage.values
                .map(
                  (lang) => PopupMenuItem<AppLanguage>(
                    value: lang,
                    child: Text(
                      lang.displayName,
                      style: TextStyle(
                        color: l10n.language == lang
                            ? ScamoraColors.emeraldGreen
                            : ScamoraColors.white,
                        fontWeight: l10n.language == lang
                            ? FontWeight.w700
                            : FontWeight.w400,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          IconButton(
            onPressed: () => AppRouter.toBookmarks(context),
            icon: const Icon(Icons.bookmarks_outlined),
            tooltip: 'Saved Bookmarks',
          ),
          IconButton(
            onPressed: () => AppRouter.toProfile(context),
            icon: const Icon(Icons.person_outline_rounded),
            tooltip: 'User Profile',
          ),
          IconButton(
            onPressed: () {
              ScamoraAuthService.instance.logout();
              AppRouter.exitToAuthStack(context);
            },
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.65),
            radius: 1.3,
            colors: [
              ScamoraColors.deepNavy,
              ScamoraColors.midnightBlack,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: ListView(
            padding: const EdgeInsets.all(ScamoraSpacing.lg),
            children: [
              Text(
                '${l10n.text('welcomePrefix')}, $displayName',
                style: textTheme.headlineMedium,
              ),
              const SizedBox(height: ScamoraSpacing.xs),
              Text(
                l10n.text('dashboardSubtitle'),
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: ScamoraSpacing.lg),
              TextField(
                controller: _searchController,
                style: const TextStyle(color: ScamoraColors.white),
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: l10n.text('searchHint'),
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
              Text(
                l10n.text('statsTitle'),
                style: textTheme.titleMedium,
              ),
              const SizedBox(height: ScamoraSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      value: '${scamCategories.length}',
                      label: 'Scam Types',
                      color: ScamoraColors.neonCyan,
                    ),
                  ),
                  const SizedBox(width: ScamoraSpacing.sm),
                  const Expanded(
                    child: _StatCard(
                      value: '8',
                      label: 'Legal Rights',
                      color: ScamoraColors.emeraldGreen,
                    ),
                  ),
                  const SizedBox(width: ScamoraSpacing.sm),
                  const Expanded(
                    child: _StatCard(
                      value: '5',
                      label: 'Quick Checks',
                      color: ScamoraColors.skyBlue,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: ScamoraSpacing.lg),
              ListenableBuilder(
                listenable: LearningProgressService.instance,
                builder: (context, _) {
                  return LearningProgressCard(
                    progress: LearningProgressService.instance,
                  );
                },
              ),
              const SizedBox(height: ScamoraSpacing.lg),
              Text(
                l10n.text('categoriesTitle'),
                style: textTheme.titleMedium,
              ),
              const SizedBox(height: ScamoraSpacing.sm),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: visibleCategories.isEmpty
                    ? ScamoraEmptyState(
                        key: const ValueKey('empty_categories'),
                        icon: Icons.search_off_rounded,
                        title: l10n.text('noMatches'),
                        message: 'No matching categories for "$_searchQuery".',
                      )
                    : ListView.separated(
                        key: ValueKey('list_${visibleCategories.length}'),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: visibleCategories.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: ScamoraSpacing.sm),
                        itemBuilder: (context, index) {
                          final category = visibleCategories[index];
                          return ScamCategoryCard(
                            category: category,
                            onTap: () => _openCategory(category),
                          );
                        },
                      ),
              ),
              const SizedBox(height: ScamoraSpacing.lg),
              if (matchingResources.isNotEmpty) ...[
                Text(
                  l10n.text('matchingResources'),
                  style: textTheme.titleMedium,
                ),
                const SizedBox(height: ScamoraSpacing.sm),
                ...matchingResources.map(
                  (entry) => Card(
                    margin: const EdgeInsets.only(bottom: ScamoraSpacing.sm),
                    child: ListTile(
                      onTap: () => AppRouter.toResources(context),
                      leading: const Icon(
                        Icons.library_books_outlined,
                        color: ScamoraColors.neonCyan,
                      ),
                      title: Text(entry.title, style: textTheme.titleMedium),
                      subtitle: Text(
                        entry.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodyMedium?.copyWith(
                          color: ScamoraColors.white.withValues(alpha: 0.78),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: ScamoraSpacing.lg),
              ],
              Container(
                padding: const EdgeInsets.all(ScamoraSpacing.md),
                decoration: BoxDecoration(
                  color: ScamoraColors.deepNavy,
                  borderRadius: ScamoraRadius.card,
                  border: Border.all(
                    color: ScamoraColors.warningYellow.withValues(alpha: 0.65),
                  ),
                  boxShadow: ScamoraShadows.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.lightbulb_outline_rounded,
                          color: ScamoraColors.warningYellow,
                          size: 20,
                        ),
                        const SizedBox(width: ScamoraSpacing.sm),
                        Expanded(
                          child: Text(
                            l10n.text('dailyTipTitle'),
                            style: textTheme.labelMedium?.copyWith(
                              color: ScamoraColors.warningYellow,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.1,
                            ),
                          ),
                        ),
                        ListenableBuilder(
                          listenable: BookmarksService.instance,
                          builder: (context, _) {
                            const tipId = 'tip_daily_otp';
                            final saved =
                                BookmarksService.instance.isBookmarked(tipId);
                            return IconButton(
                              onPressed: () {
                                BookmarksService.instance.toggle(
                                  const BookmarkItem(
                                    id: tipId,
                                    type: BookmarkType.tip,
                                    title: 'Daily Safety Tip: Guard OTPs & PINs',
                                    subtitle:
                                        'Never share one-time passwords (OTPs), PINs, or remote-access codes.',
                                  ),
                                );
                              },
                              icon: Icon(
                                saved
                                    ? Icons.bookmark_rounded
                                    : Icons.bookmark_border_rounded,
                                color: ScamoraColors.warningYellow,
                                size: 20,
                              ),
                              tooltip: saved
                                  ? 'Remove tip bookmark'
                                  : 'Bookmark safety tip',
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: ScamoraSpacing.sm),
                    Text(
                      'Never share one-time passwords (OTPs), PINs, or remote-access codes. Legitimate banks and legal authorities will never demand urgent transfers over phone calls.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: ScamoraColors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: ScamoraSpacing.lg),
              InkWell(
                borderRadius: ScamoraRadius.card,
                onTap: () => AppRouter.toRights(context),
                child: Container(
                  padding: const EdgeInsets.all(ScamoraSpacing.md),
                  decoration: BoxDecoration(
                    color: ScamoraColors.deepNavy,
                    borderRadius: ScamoraRadius.card,
                    border: Border.all(
                      color: ScamoraColors.emeraldGreen.withValues(alpha: 0.55),
                    ),
                    boxShadow: ScamoraShadows.sm,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.gavel_outlined,
                        color: ScamoraColors.emeraldGreen,
                        size: 26,
                      ),
                      const SizedBox(width: ScamoraSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Rights & Responsibilities',
                              style: textTheme.titleMedium,
                            ),
                            const SizedBox(height: ScamoraSpacing.xs),
                            Text(
                              'Learn your digital safety rights, privacy duties, and scam response steps.',
                              style: textTheme.labelMedium?.copyWith(
                                color: ScamoraColors.white.withValues(alpha: 0.78),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        color: ScamoraColors.emeraldGreen,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: ScamoraSpacing.md),
              InkWell(
                borderRadius: ScamoraRadius.card,
                onTap: () => AppRouter.toQuiz(context),
                child: Container(
                  padding: const EdgeInsets.all(ScamoraSpacing.md),
                  decoration: BoxDecoration(
                    color: ScamoraColors.deepNavy,
                    borderRadius: ScamoraRadius.card,
                    border: Border.all(
                      color: ScamoraColors.neonCyan.withValues(alpha: 0.55),
                    ),
                    boxShadow: ScamoraShadows.sm,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.quiz_outlined,
                        color: ScamoraColors.neonCyan,
                        size: 26,
                      ),
                      const SizedBox(width: ScamoraSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Scam Awareness Quiz',
                              style: textTheme.titleMedium,
                            ),
                            const SizedBox(height: ScamoraSpacing.xs),
                            Text(
                              'Test your knowledge with 20 real-world scam scenarios.',
                              style: textTheme.labelMedium?.copyWith(
                                color: ScamoraColors.white.withValues(alpha: 0.78),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        color: ScamoraColors.neonCyan,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: ScamoraSpacing.md),
              InkWell(
                borderRadius: ScamoraRadius.card,
                onTap: () => AppRouter.toExamples(context),
                child: Container(
                  padding: const EdgeInsets.all(ScamoraSpacing.md),
                  decoration: BoxDecoration(
                    color: ScamoraColors.deepNavy,
                    borderRadius: ScamoraRadius.card,
                    border: Border.all(
                      color: ScamoraColors.warningYellow.withValues(alpha: 0.55),
                    ),
                    boxShadow: ScamoraShadows.sm,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.warning_amber_rounded,
                        color: ScamoraColors.warningYellow,
                        size: 26,
                      ),
                      const SizedBox(width: ScamoraSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Real-Life Scam Examples',
                              style: textTheme.titleMedium,
                            ),
                            const SizedBox(height: ScamoraSpacing.xs),
                            Text(
                              'See realistic fake messages, job offers, links, and payment traps.',
                              style: textTheme.labelMedium?.copyWith(
                                color: ScamoraColors.white.withValues(alpha: 0.78),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        color: ScamoraColors.warningYellow,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: ScamoraSpacing.md),
              InkWell(
                borderRadius: ScamoraRadius.card,
                onTap: () => AppRouter.toMessageChecker(context),
                child: Container(
                  padding: const EdgeInsets.all(ScamoraSpacing.md),
                  decoration: BoxDecoration(
                    color: ScamoraColors.deepNavy,
                    borderRadius: ScamoraRadius.card,
                    border: Border.all(
                      color: ScamoraColors.skyBlue.withValues(alpha: 0.55),
                    ),
                    boxShadow: ScamoraShadows.sm,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.manage_search_rounded,
                        color: ScamoraColors.skyBlue,
                        size: 26,
                      ),
                      const SizedBox(width: ScamoraSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Suspicious Message Checker',
                              style: textTheme.titleMedium,
                            ),
                            const SizedBox(height: ScamoraSpacing.xs),
                            Text(
                              'Paste an SMS, email, or link to scan for common scam indicators.',
                              style: textTheme.labelMedium?.copyWith(
                                color: ScamoraColors.white.withValues(alpha: 0.78),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        color: ScamoraColors.skyBlue,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: ScamoraSpacing.md),
              InkWell(
                borderRadius: ScamoraRadius.card,
                onTap: () => AppRouter.toResources(context),
                child: Container(
                  padding: const EdgeInsets.all(ScamoraSpacing.md),
                  decoration: BoxDecoration(
                    color: ScamoraColors.deepNavy,
                    borderRadius: ScamoraRadius.card,
                    border: Border.all(
                      color: ScamoraColors.electricBlue.withValues(alpha: 0.55),
                    ),
                    boxShadow: ScamoraShadows.sm,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.library_books_outlined,
                        color: ScamoraColors.electricBlue,
                        size: 26,
                      ),
                      const SizedBox(width: ScamoraSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Safety Resources',
                              style: textTheme.titleMedium,
                            ),
                            const SizedBox(height: ScamoraSpacing.xs),
                            Text(
                              'Trusted awareness portals, reporting channels, and official links.',
                              style: textTheme.labelMedium?.copyWith(
                                color: ScamoraColors.white.withValues(alpha: 0.78),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        color: ScamoraColors.electricBlue,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: ScamoraSpacing.lg),
              ElevatedButton.icon(
                onPressed: () => AppRouter.toEmergency(context),
                icon: const Icon(Icons.emergency_outlined),
                label: Text(l10n.text('emergencyHelp')),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ScamoraColors.dangerRed,
                  foregroundColor: ScamoraColors.midnightBlack,
                  padding: const EdgeInsets.symmetric(
                    horizontal: ScamoraSpacing.lg,
                    vertical: ScamoraSpacing.md,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: ScamoraRadius.button,
                  ),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
            ),
          ),
        ),
      ),
    ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.value,
    required this.label,
    required this.color,
  });

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: ScamoraSpacing.sm,
        vertical: ScamoraSpacing.md,
      ),
      decoration: BoxDecoration(
        color: ScamoraColors.deepNavy,
        borderRadius: ScamoraRadius.card,
        border: Border.all(
          color: color.withValues(alpha: 0.45),
        ),
        boxShadow: ScamoraShadows.sm,
      ),
      child: Column(
        children: [
          Text(
            value,
            style: textTheme.titleLarge?.copyWith(
              color: color,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: ScamoraSpacing.xs),
          Text(
            label,
            textAlign: TextAlign.center,
            style: textTheme.labelMedium?.copyWith(
              color: ScamoraColors.white.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}
