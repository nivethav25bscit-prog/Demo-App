import 'package:material_ui/material_ui.dart';
import 'package:scamora/services/learning_progress_service.dart';
import 'package:scamora/theme/theme.dart';

/// Progress card displaying topic completion percentage, quiz attempts,
/// scores, and simple visual bar statistics.
class LearningProgressCard extends StatelessWidget {
  const LearningProgressCard({
    super.key,
    required this.progress,
  });

  final LearningProgressService progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final completionPct = progress.topicCompletionPercentage;

    return Container(
      padding: const EdgeInsets.all(ScamoraSpacing.md),
      decoration: BoxDecoration(
        color: ScamoraColors.deepNavy,
        borderRadius: ScamoraRadius.card,
        border: Border.all(
          color: ScamoraColors.emeraldGreen.withValues(alpha: 0.55),
        ),
        boxShadow: ScamoraShadows.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.insights_rounded,
                color: ScamoraColors.emeraldGreen,
                size: 22,
              ),
              const SizedBox(width: ScamoraSpacing.sm),
              Expanded(
                child: Text(
                  'Learning Progress',
                  style: textTheme.titleMedium,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: ScamoraSpacing.sm,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: ScamoraColors.emeraldGreen.withValues(alpha: 0.16),
                  borderRadius: ScamoraRadius.chip,
                ),
                child: Text(
                  '$completionPct% Complete',
                  style: textTheme.labelMedium?.copyWith(
                    color: ScamoraColors.emeraldGreen,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: ScamoraSpacing.sm),
          ClipRRect(
            borderRadius: ScamoraRadius.chip,
            child: LinearProgressIndicator(
              value: progress.topicCompletionRatio,
              minHeight: 8,
              backgroundColor: ScamoraColors.midnightBlack,
              valueColor: const AlwaysStoppedAnimation<Color>(
                ScamoraColors.emeraldGreen,
              ),
            ),
          ),
          const SizedBox(height: ScamoraSpacing.md),
          Row(
            children: [
              Expanded(
                child: _MiniMetric(
                  label: 'Topics Done',
                  value:
                      '${progress.completedTopicsCount}/${progress.totalTopicsCount}',
                  color: ScamoraColors.neonCyan,
                ),
              ),
              const SizedBox(width: ScamoraSpacing.sm),
              Expanded(
                child: _MiniMetric(
                  label: 'Quiz Attempts',
                  value: '${progress.quizAttemptsCount}',
                  color: ScamoraColors.skyBlue,
                ),
              ),
              const SizedBox(width: ScamoraSpacing.sm),
              Expanded(
                child: _MiniMetric(
                  label: 'Best Score',
                  value: '${progress.bestQuizPercentage}%',
                  color: ScamoraColors.warningYellow,
                ),
              ),
            ],
          ),
          if (progress.quizAttempts.isNotEmpty) ...[
            const SizedBox(height: ScamoraSpacing.md),
            Text(
              'Recent Quiz Scores (Avg: ${progress.averageQuizPercentage}%)',
              style: textTheme.labelMedium?.copyWith(
                color: ScamoraColors.skyBlue,
              ),
            ),
            const SizedBox(height: ScamoraSpacing.xs),
            SizedBox(
              height: 44,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: progress.quizAttempts
                    .reversed
                    .take(6)
                    .toList()
                    .reversed
                    .map((attempt) {
                  final barHeight =
                      (attempt.percentage / 100 * 32).clamp(4.0, 32.0);
                  final barColor = attempt.percentage >= 80
                      ? ScamoraColors.emeraldGreen
                      : attempt.percentage >= 50
                          ? ScamoraColors.neonCyan
                          : ScamoraColors.warningYellow;
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: barHeight,
                            decoration: BoxDecoration(
                              color: barColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${attempt.percentage}%',
                            style: textTheme.labelMedium?.copyWith(
                              fontSize: 9,
                              color: ScamoraColors.white.withValues(alpha: 0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _MiniMetric extends StatelessWidget {
  const _MiniMetric({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: ScamoraSpacing.xs,
        vertical: ScamoraSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: ScamoraColors.midnightBlack.withValues(alpha: 0.55),
        borderRadius: ScamoraRadius.button,
      ),
      child: Column(
        children: [
          Text(
            value,
            style: textTheme.titleMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: textTheme.labelMedium?.copyWith(
              color: ScamoraColors.white.withValues(alpha: 0.75),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
