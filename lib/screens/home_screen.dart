import 'package:material_ui/material_ui.dart';
import 'package:scamora/navigation/app_router.dart';
import 'package:scamora/services/auth_service.dart';
import 'package:scamora/theme/theme.dart';

class _CategoryShortcut {
  const _CategoryShortcut({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
}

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

  static const List<_CategoryShortcut> _categories = [
    _CategoryShortcut(
      title: 'Key Definitions',
      subtitle: 'Phishing, spoofing & social engineering',
      icon: Icons.menu_book_outlined,
      accentColor: ScamoraColors.neonCyan,
    ),
    _CategoryShortcut(
      title: 'Legal Rights',
      subtitle: 'Consumer protection & dispute rights',
      icon: Icons.gavel_outlined,
      accentColor: ScamoraColors.emeraldGreen,
    ),
    _CategoryShortcut(
      title: 'Responsibilities',
      subtitle: 'Safe digital conduct & reporting',
      icon: Icons.verified_user_outlined,
      accentColor: ScamoraColors.skyBlue,
    ),
    _CategoryShortcut(
      title: 'Scam Examples',
      subtitle: 'Real-world cases & red flags',
      icon: Icons.warning_amber_rounded,
      accentColor: ScamoraColors.warningYellow,
    ),
    _CategoryShortcut(
      title: 'Concept Check',
      subtitle: 'Test your scam awareness skills',
      icon: Icons.quiz_outlined,
      accentColor: ScamoraColors.electricBlue,
    ),
    _CategoryShortcut(
      title: 'Quick Reference',
      subtitle: 'Step-by-step response checklist',
      icon: Icons.fact_check_outlined,
      accentColor: ScamoraColors.emeraldGreen,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_CategoryShortcut> get _filteredCategories {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) {
      return _categories;
    }
    return _categories
        .where(
          (item) =>
              item.title.toLowerCase().contains(query) ||
              item.subtitle.toLowerCase().contains(query),
        )
        .toList();
  }

  void _showEmergencyHelpSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: ScamoraColors.deepNavy,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(ScamoraRadius.xl),
        ),
      ),
      builder: (sheetContext) {
        final textTheme = Theme.of(sheetContext).textTheme;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(ScamoraSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.emergency_outlined,
                      color: ScamoraColors.dangerRed,
                      size: 28,
                    ),
                    const SizedBox(width: ScamoraSpacing.sm),
                    Text(
                      'Emergency Scam Help',
                      style: textTheme.titleLarge?.copyWith(
                        color: ScamoraColors.dangerRed,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: ScamoraSpacing.md),
                const _EmergencyStep(
                  number: '1',
                  text: 'Freeze compromised bank accounts or cards immediately.',
                ),
                const _EmergencyStep(
                  number: '2',
                  text: 'Preserve screenshots, URLs, transaction IDs, and caller numbers.',
                ),
                const _EmergencyStep(
                  number: '3',
                  text: 'Report the incident to your national cybercrime portal and local authorities.',
                ),
                const SizedBox(height: ScamoraSpacing.lg),
                ElevatedButton(
                  onPressed: () => Navigator.of(sheetContext).pop(),
                  child: const Text('Got It'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openCategory(_CategoryShortcut category) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${category.title}: ${category.subtitle}'),
          backgroundColor: ScamoraColors.deepNavy,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final displayName = widget.userLabel?.trim().isNotEmpty == true
        ? widget.userLabel!.trim()
        : 'Defender';
    final visibleCategories = _filteredCategories;

    return Scaffold(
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
          child: ListView(
            padding: const EdgeInsets.all(ScamoraSpacing.lg),
            children: [
              Text(
                'Welcome, $displayName',
                style: textTheme.headlineMedium,
              ),
              const SizedBox(height: ScamoraSpacing.xs),
              Text(
                'Stay informed with structured legal awareness, rights, and scam defense.',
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
                  hintText: 'Search scams, rights, or legal terms...',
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
                'Scam Awareness Statistics',
                style: textTheme.titleMedium,
              ),
              const SizedBox(height: ScamoraSpacing.sm),
              const Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      value: '12',
                      label: 'Scam Types',
                      color: ScamoraColors.neonCyan,
                    ),
                  ),
                  SizedBox(width: ScamoraSpacing.sm),
                  Expanded(
                    child: _StatCard(
                      value: '8',
                      label: 'Legal Rights',
                      color: ScamoraColors.emeraldGreen,
                    ),
                  ),
                  SizedBox(width: ScamoraSpacing.sm),
                  Expanded(
                    child: _StatCard(
                      value: '5',
                      label: 'Quick Checks',
                      color: ScamoraColors.skyBlue,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: ScamoraSpacing.lg),
              Text(
                'Category Shortcuts',
                style: textTheme.titleMedium,
              ),
              const SizedBox(height: ScamoraSpacing.sm),
              if (visibleCategories.isEmpty)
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
                    'No matching categories for "$_searchQuery".',
                    style: textTheme.bodyMedium,
                  ),
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: visibleCategories.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: ScamoraSpacing.sm,
                    mainAxisSpacing: ScamoraSpacing.sm,
                    childAspectRatio: 1.25,
                  ),
                  itemBuilder: (context, index) {
                    final category = visibleCategories[index];
                    return _CategoryCard(
                      category: category,
                      onTap: () => _openCategory(category),
                    );
                  },
                ),
              const SizedBox(height: ScamoraSpacing.lg),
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
                        Text(
                          'Daily Safety Tip',
                          style: textTheme.labelMedium?.copyWith(
                            color: ScamoraColors.warningYellow,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.1,
                          ),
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
              ElevatedButton.icon(
                onPressed: _showEmergencyHelpSheet,
                icon: const Icon(Icons.emergency_outlined),
                label: const Text('Emergency Help'),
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

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.category,
    required this.onTap,
  });

  final _CategoryShortcut category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      borderRadius: ScamoraRadius.card,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(ScamoraSpacing.md),
        decoration: BoxDecoration(
          color: ScamoraColors.deepNavy,
          borderRadius: ScamoraRadius.card,
          border: Border.all(
            color: category.accentColor.withValues(alpha: 0.4),
          ),
          boxShadow: ScamoraShadows.sm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(category.icon, color: category.accentColor, size: 24),
            const Spacer(),
            Text(
              category.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.titleMedium?.copyWith(fontSize: 15),
            ),
            const SizedBox(height: ScamoraSpacing.xs),
            Text(
              category.subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelMedium?.copyWith(
                color: ScamoraColors.white.withValues(alpha: 0.72),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmergencyStep extends StatelessWidget {
  const _EmergencyStep({required this.number, required this.text});

  final String number;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: ScamoraSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 12,
            backgroundColor: ScamoraColors.dangerRed.withValues(alpha: 0.2),
            child: Text(
              number,
              style: const TextStyle(
                color: ScamoraColors.dangerRed,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: ScamoraSpacing.sm),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: ScamoraColors.white,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
