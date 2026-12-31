import 'package:material_ui/material_ui.dart';
import 'package:scamora/data/scam_categories.dart';
import 'package:scamora/navigation/app_router.dart';
import 'package:scamora/services/auth_service.dart';
import 'package:scamora/services/bookmarks_service.dart';
import 'package:scamora/services/reminder_service.dart';
import 'package:scamora/theme/theme.dart';
import 'package:scamora/utils/validation.dart';
import 'package:scamora/widgets/scamora_button.dart';
import 'package:scamora/widgets/scamora_text_field.dart';

/// User profile screen showing name, email, learning statistics,
/// quiz scores, bookmarked content, profile editing, and logout.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _showEditProfileDialog(BuildContext context) async {
    final auth = ScamoraAuthService.instance;
    final user = auth.currentUser;
    final nameController = TextEditingController(text: user?.name ?? '');
    final emailController = TextEditingController(text: user?.email ?? '');
    final formKey = GlobalKey<FormState>();
    String? errorMessage;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: ScamoraColors.deepNavy,
              title: const Text('Edit Profile'),
              content: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ScamoraTextField(
                      controller: nameController,
                      label: 'Name',
                      hint: 'Enter your full name',
                      prefixIcon: Icons.person_outline_rounded,
                      validator: ScamoraValidation.validateName,
                    ),
                    const SizedBox(height: ScamoraSpacing.md),
                    ScamoraTextField(
                      controller: emailController,
                      label: 'Email',
                      hint: 'you@example.com',
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: ScamoraValidation.validateEmail,
                    ),
                    if (errorMessage != null) ...[
                      const SizedBox(height: ScamoraSpacing.sm),
                      Text(
                        errorMessage!,
                        style: const TextStyle(color: ScamoraColors.dangerRed),
                      ),
                    ],
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (!(formKey.currentState?.validate() ?? false)) {
                      return;
                    }
                    final result = auth.updateProfile(
                      name: nameController.text,
                      email: emailController.text,
                    );
                    if (!result.success) {
                      setDialogState(() {
                        errorMessage = result.error;
                      });
                      return;
                    }
                    Navigator.of(dialogContext).pop();
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );

    nameController.dispose();
    emailController.dispose();
  }

  Future<void> _handleReminderToggle(
    BuildContext context,
    bool enable,
  ) async {
    final reminders = ReminderService.instance;
    if (!enable) {
      reminders.disableReminders();
      return;
    }

    if (reminders.permissionGranted) {
      reminders.enableWithPermission(userGrantedPermission: true);
      return;
    }

    final granted = await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            backgroundColor: ScamoraColors.deepNavy,
            title: const Text('Allow Daily Safety Reminders?'),
            content: const Text(
              'Scamora can send one short daily reminder with a scam-prevention tip. You can turn this off anytime.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: const Text('Not Now'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: const Text('Allow'),
              ),
            ],
          ),
        ) ??
        false;

    reminders.enableWithPermission(userGrantedPermission: granted);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final auth = ScamoraAuthService.instance;
    final bookmarks = BookmarksService.instance;
    final reminders = ReminderService.instance;

    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: const Text('User Profile'),
        actions: [
          IconButton(
            onPressed: () => _showEditProfileDialog(context),
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Edit Profile',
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
          child: ListenableBuilder(
            listenable: Listenable.merge([auth, bookmarks, reminders]),
            builder: (context, _) {
              final user = auth.currentUser;
              final displayName =
                  user?.name.isNotEmpty == true ? user!.name : 'Scamora Defender';
              final displayEmail = user?.email.isNotEmpty == true
                  ? user!.email
                  : 'defender@scamora.app';

              return ListView(
                padding: const EdgeInsets.all(ScamoraSpacing.lg),
                children: [
                  Container(
                    padding: const EdgeInsets.all(ScamoraSpacing.lg),
                    decoration: BoxDecoration(
                      color: ScamoraColors.deepNavy,
                      borderRadius: ScamoraRadius.card,
                      border: Border.all(
                        color: ScamoraColors.neonCyan.withValues(alpha: 0.55),
                      ),
                      boxShadow: ScamoraShadows.md,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color:
                                ScamoraColors.emeraldGreen.withValues(alpha: 0.16),
                            border: Border.all(
                              color: ScamoraColors.emeraldGreen,
                              width: 1.5,
                            ),
                          ),
                          child: const Icon(
                            Icons.person_outline_rounded,
                            color: ScamoraColors.emeraldGreen,
                            size: 32,
                          ),
                        ),
                        const SizedBox(width: ScamoraSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                displayName,
                                style: textTheme.titleLarge,
                              ),
                              const SizedBox(height: ScamoraSpacing.xs),
                              Text(
                                displayEmail,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: ScamoraColors.skyBlue,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: ScamoraSpacing.lg),
                  Text('Learning Statistics', style: textTheme.titleMedium),
                  const SizedBox(height: ScamoraSpacing.sm),
                  Row(
                    children: [
                      Expanded(
                        child: _ProfileStatCard(
                          value: '${scamCategories.length}',
                          label: 'Scam Topics',
                          color: ScamoraColors.neonCyan,
                        ),
                      ),
                      const SizedBox(width: ScamoraSpacing.sm),
                      Expanded(
                        child: _ProfileStatCard(
                          value: '${auth.quizzesCompleted}',
                          label: 'Quizzes Done',
                          color: ScamoraColors.emeraldGreen,
                        ),
                      ),
                      const SizedBox(width: ScamoraSpacing.sm),
                      Expanded(
                        child: _ProfileStatCard(
                          value: '${bookmarks.items.length}',
                          label: 'Bookmarks',
                          color: ScamoraColors.warningYellow,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: ScamoraSpacing.lg),
                  Text('Quiz Scores', style: textTheme.titleMedium),
                  const SizedBox(height: ScamoraSpacing.sm),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(ScamoraSpacing.md),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.emoji_events_outlined,
                            color: ScamoraColors.warningYellow,
                            size: 28,
                          ),
                          const SizedBox(width: ScamoraSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Best Score: ${auth.bestQuizScore}',
                                  style: textTheme.titleMedium,
                                ),
                                const SizedBox(height: ScamoraSpacing.xs),
                                Text(
                                  auth.lastQuizTotal > 0
                                      ? 'Last Quiz: ${auth.lastQuizScore} / ${auth.lastQuizTotal}'
                                      : 'No quiz attempts recorded yet.',
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: ScamoraColors.white
                                        .withValues(alpha: 0.78),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: ScamoraSpacing.lg),
                  Row(
                    children: [
                      Text('Bookmarked Content', style: textTheme.titleMedium),
                      const Spacer(),
                      TextButton(
                        onPressed: () => AppRouter.toBookmarks(context),
                        child: const Text('View All'),
                      ),
                    ],
                  ),
                  if (bookmarks.items.isEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(ScamoraSpacing.md),
                        child: Text(
                          'No bookmarks saved yet.',
                          style: textTheme.bodyMedium?.copyWith(
                            color: ScamoraColors.white.withValues(alpha: 0.75),
                          ),
                        ),
                      ),
                    )
                  else
                    ...bookmarks.items.take(3).map(
                          (item) => Card(
                            child: ListTile(
                              leading: Icon(
                                item.type.icon,
                                color: item.type.color,
                              ),
                              title: Text(item.title, style: textTheme.titleMedium),
                              subtitle: Text(
                                item.type.label,
                                style: textTheme.labelMedium?.copyWith(
                                  color: item.type.color,
                                ),
                              ),
                            ),
                          ),
                        ),
                  const SizedBox(height: ScamoraSpacing.lg),
                  Text('Daily Safety Reminders', style: textTheme.titleMedium),
                  const SizedBox(height: ScamoraSpacing.sm),
                  Card(
                    child: SwitchListTile(
                      value: reminders.dailyRemindersEnabled,
                      onChanged: (value) =>
                          _handleReminderToggle(context, value),
                      activeThumbColor: ScamoraColors.emeraldGreen,
                      title: Text(
                        'Daily Scam-Awareness Reminder',
                        style: textTheme.titleMedium?.copyWith(fontSize: 15),
                      ),
                      subtitle: Text(
                        reminders.dailyRemindersEnabled
                            ? 'Scheduled daily at ${reminders.formattedTime}'
                            : 'Optional daily safety tip (requires permission)',
                        style: textTheme.bodyMedium?.copyWith(
                          color: ScamoraColors.white.withValues(alpha: 0.78),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: ScamoraSpacing.lg),
                  ScamoraButton(
                    label: 'Edit Profile',
                    variant: ScamoraButtonVariant.outlined,
                    onPressed: () => _showEditProfileDialog(context),
                  ),
                  const SizedBox(height: ScamoraSpacing.md),
                  ElevatedButton.icon(
                    onPressed: () {
                      auth.logout();
                      AppRouter.exitToAuthStack(context);
                    },
                    icon: const Icon(Icons.logout_rounded),
                    label: const Text('Logout'),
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
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ProfileStatCard extends StatelessWidget {
  const _ProfileStatCard({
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
        border: Border.all(color: color.withValues(alpha: 0.45)),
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
