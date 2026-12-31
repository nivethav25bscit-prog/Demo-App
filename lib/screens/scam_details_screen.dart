import 'package:material_ui/material_ui.dart';
import 'package:scamora/data/scam_categories.dart';
import 'package:scamora/services/bookmarks_service.dart';
import 'package:scamora/services/learning_progress_service.dart';
import 'package:scamora/theme/theme.dart';

/// Dynamic scam details screen displaying meaning, how it works,
/// warning signs, prevention methods, and a practical example.
class ScamDetailsScreen extends StatelessWidget {
  const ScamDetailsScreen({
    super.key,
    required this.category,
  });

  final ScamCategory category;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final accentColor = category.warningLevel.color;

    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: Text(category.title),
        actions: [
          ListenableBuilder(
            listenable: BookmarksService.instance,
            builder: (context, _) {
              final bookmarkId = 'category_${category.id}';
              final saved = BookmarksService.instance.isBookmarked(bookmarkId);
              return IconButton(
                onPressed: () {
                  BookmarksService.instance.toggle(
                    BookmarkItem(
                      id: bookmarkId,
                      type: BookmarkType.category,
                      title: category.title,
                      subtitle: category.description,
                    ),
                  );
                },
                icon: Icon(
                  saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                  color: saved ? ScamoraColors.emeraldGreen : ScamoraColors.white,
                ),
                tooltip: saved ? 'Remove bookmark' : 'Bookmark category',
              );
            },
          ),
        ],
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
              _HeaderCard(
                category: category,
                accentColor: accentColor,
                textTheme: textTheme,
              ),
              const SizedBox(height: ScamoraSpacing.lg),
              _DetailSection(
                icon: Icons.info_outline_rounded,
                title: 'Meaning',
                accentColor: ScamoraColors.neonCyan,
                child: Text(
                  category.meaning,
                  style: textTheme.bodyLarge?.copyWith(
                    color: ScamoraColors.white.withValues(alpha: 0.9),
                  ),
                ),
              ),
              _DetailSection(
                icon: Icons.settings_outlined,
                title: 'How It Works',
                accentColor: ScamoraColors.skyBlue,
                child: Text(
                  category.howItWorks,
                  style: textTheme.bodyLarge?.copyWith(
                    color: ScamoraColors.white.withValues(alpha: 0.9),
                  ),
                ),
              ),
              _DetailSection(
                icon: Icons.warning_amber_rounded,
                title: 'Common Warning Signs',
                accentColor: ScamoraColors.warningYellow,
                child: _BulletList(
                  items: category.warningSigns,
                  bulletIcon: Icons.error_outline_rounded,
                  bulletColor: ScamoraColors.warningYellow,
                ),
              ),
              _DetailSection(
                icon: Icons.verified_user_outlined,
                title: 'Prevention Methods',
                accentColor: ScamoraColors.emeraldGreen,
                child: _BulletList(
                  items: category.preventionMethods,
                  bulletIcon: Icons.check_circle_outline_rounded,
                  bulletColor: ScamoraColors.emeraldGreen,
                ),
              ),
              _DetailSection(
                icon: Icons.auto_stories_outlined,
                title: 'Practical Example',
                accentColor: ScamoraColors.electricBlue,
                child: Container(
                  padding: const EdgeInsets.all(ScamoraSpacing.md),
                  decoration: BoxDecoration(
                    color: ScamoraColors.midnightBlack.withValues(alpha: 0.55),
                    borderRadius: ScamoraRadius.button,
                    border: Border.all(
                      color: ScamoraColors.neonCyan.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Text(
                    category.practicalExample,
                    style: textTheme.bodyMedium?.copyWith(
                      color: ScamoraColors.white.withValues(alpha: 0.92),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: ScamoraSpacing.md),
              ListenableBuilder(
                listenable: LearningProgressService.instance,
                builder: (context, _) {
                  final progress = LearningProgressService.instance;
                  final completed = progress.isTopicCompleted(category.id);
                  return ElevatedButton.icon(
                    onPressed: () => progress.toggleTopicCompleted(category.id),
                    icon: Icon(
                      completed
                          ? Icons.check_circle_rounded
                          : Icons.check_circle_outline_rounded,
                    ),
                    label: Text(
                      completed ? 'Topic Completed' : 'Mark Topic as Completed',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: completed
                          ? ScamoraColors.emeraldGreen
                          : ScamoraColors.deepNavy,
                      foregroundColor: completed
                          ? ScamoraColors.midnightBlack
                          : ScamoraColors.emeraldGreen,
                      side: const BorderSide(
                        color: ScamoraColors.emeraldGreen,
                        width: 1.4,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({
    required this.category,
    required this.accentColor,
    required this.textTheme,
  });

  final ScamCategory category;
  final Color accentColor;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(ScamoraSpacing.lg),
      decoration: BoxDecoration(
        color: ScamoraColors.deepNavy,
        borderRadius: ScamoraRadius.card,
        border: Border.all(
          color: accentColor.withValues(alpha: 0.55),
        ),
        boxShadow: ScamoraShadows.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.16),
                  borderRadius: ScamoraRadius.button,
                ),
                child: Icon(category.icon, color: accentColor, size: 30),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: ScamoraSpacing.md,
                  vertical: ScamoraSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.16),
                  borderRadius: ScamoraRadius.chip,
                  border: Border.all(color: accentColor),
                ),
                child: Text(
                  '${category.warningLevel.label} RISK',
                  style: textTheme.labelMedium?.copyWith(
                    color: accentColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: ScamoraSpacing.md),
          Text(category.title, style: textTheme.headlineMedium),
          const SizedBox(height: ScamoraSpacing.xs),
          Text(
            category.description,
            style: textTheme.bodyMedium?.copyWith(
              color: ScamoraColors.skyBlue,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailSection extends StatelessWidget {
  const _DetailSection({
    required this.icon,
    required this.title,
    required this.accentColor,
    required this.child,
  });

  final IconData icon;
  final String title;
  final Color accentColor;
  final Widget child;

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
                Icon(icon, color: accentColor, size: 22),
                const SizedBox(width: ScamoraSpacing.sm),
                Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(color: accentColor),
                ),
              ],
            ),
            const SizedBox(height: ScamoraSpacing.sm),
            child,
          ],
        ),
      ),
    );
  }
}

class _BulletList extends StatelessWidget {
  const _BulletList({
    required this.items,
    required this.bulletIcon,
    required this.bulletColor,
  });

  final List<String> items;
  final IconData bulletIcon;
  final Color bulletColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: items
          .map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: ScamoraSpacing.sm),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Icon(bulletIcon, size: 18, color: bulletColor),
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
          )
          .toList(),
    );
  }
}
