import 'package:material_ui/material_ui.dart';
import 'package:scamora/services/bookmarks_service.dart';
import 'package:scamora/theme/theme.dart';

/// Displays bookmarked scam categories, safety tips, and educational articles.
class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({super.key});

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  BookmarkType? _selectedFilter;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final bookmarks = BookmarksService.instance;

    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: const Text('Saved Bookmarks'),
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
          child: ListenableBuilder(
            listenable: bookmarks,
            builder: (context, _) {
              final filtered = _selectedFilter == null
                  ? bookmarks.items
                  : bookmarks.items
                      .where((item) => item.type == _selectedFilter)
                      .toList();

              return ListView(
                padding: const EdgeInsets.all(ScamoraSpacing.lg),
                children: [
                  Text(
                    'Your Saved Items',
                    style: textTheme.headlineMedium,
                  ),
                  const SizedBox(height: ScamoraSpacing.xs),
                  Text(
                    'Quickly revisit bookmarked scam categories, safety tips, and educational articles.',
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: ScamoraSpacing.md),
                  Wrap(
                    spacing: ScamoraSpacing.sm,
                    runSpacing: ScamoraSpacing.xs,
                    children: [
                      _FilterChipButton(
                        label: 'All',
                        selected: _selectedFilter == null,
                        onTap: () => setState(() => _selectedFilter = null),
                      ),
                      ...BookmarkType.values.map(
                        (type) => _FilterChipButton(
                          label: type.label,
                          selected: _selectedFilter == type,
                          onTap: () => setState(() => _selectedFilter = type),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: ScamoraSpacing.lg),
                  if (filtered.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(ScamoraSpacing.xl),
                      decoration: BoxDecoration(
                        color: ScamoraColors.deepNavy,
                        borderRadius: ScamoraRadius.card,
                        border: Border.all(
                          color: ScamoraColors.electricBlue.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.bookmark_border_rounded,
                            color: ScamoraColors.skyBlue,
                            size: 44,
                          ),
                          const SizedBox(height: ScamoraSpacing.md),
                          Text(
                            'No bookmarks saved yet',
                            style: textTheme.titleMedium,
                          ),
                          const SizedBox(height: ScamoraSpacing.xs),
                          Text(
                            'Tap the bookmark icon on any scam category, daily safety tip, or resource article to save it here.',
                            textAlign: TextAlign.center,
                            style: textTheme.bodyMedium?.copyWith(
                              color: ScamoraColors.white.withValues(alpha: 0.75),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ...filtered.map(
                      (item) => Card(
                        margin: const EdgeInsets.only(bottom: ScamoraSpacing.sm),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(ScamoraSpacing.md),
                          leading: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: item.type.color.withValues(alpha: 0.15),
                              borderRadius: ScamoraRadius.button,
                            ),
                            child: Icon(item.type.icon, color: item.type.color),
                          ),
                          title: Text(
                            item.title,
                            style: textTheme.titleMedium?.copyWith(fontSize: 16),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: ScamoraSpacing.xs),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.type.label.toUpperCase(),
                                  style: textTheme.labelMedium?.copyWith(
                                    color: item.type.color,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  item.subtitle,
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: ScamoraColors.white
                                        .withValues(alpha: 0.8),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          trailing: IconButton(
                            onPressed: () => bookmarks.remove(item.id),
                            icon: const Icon(
                              Icons.bookmark_remove_outlined,
                              color: ScamoraColors.dangerRed,
                            ),
                            tooltip: 'Remove bookmark',
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: ScamoraColors.emeraldGreen,
      backgroundColor: ScamoraColors.deepNavy,
      labelStyle: TextStyle(
        color: selected ? ScamoraColors.midnightBlack : ScamoraColors.white,
        fontWeight: FontWeight.w600,
      ),
      side: BorderSide(
        color: selected
            ? ScamoraColors.emeraldGreen
            : ScamoraColors.electricBlue.withValues(alpha: 0.5),
      ),
    );
  }
}
