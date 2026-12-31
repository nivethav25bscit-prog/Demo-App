import 'package:material_ui/material_ui.dart';
import 'package:scamora/data/quiz_questions.dart';
import 'package:scamora/services/auth_service.dart';
import 'package:scamora/services/learning_progress_service.dart';
import 'package:scamora/theme/theme.dart';
import 'package:scamora/widgets/scamora_button.dart';

/// Interactive scam-awareness quiz screen with progress indicator,
/// immediate answer explanations, score calculation, results, and retry.
class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    this.questions = quizQuestions,
  });

  final List<QuizQuestion> questions;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOptionIndex;
  bool _isFinished = false;

  QuizQuestion get _currentQuestion => widget.questions[_currentIndex];
  bool get _hasAnswered => _selectedOptionIndex != null;
  bool get _isLastQuestion => _currentIndex == widget.questions.length - 1;

  void _selectOption(int index) {
    if (_hasAnswered) {
      return;
    }

    setState(() {
      _selectedOptionIndex = index;
      if (index == _currentQuestion.correctIndex) {
        _score++;
      }
    });
  }

  void _handleNext() {
    if (!_hasAnswered) {
      return;
    }

    setState(() {
      if (_isLastQuestion) {
        _isFinished = true;
        ScamoraAuthService.instance
            .recordQuizResult(_score, widget.questions.length);
        LearningProgressService.instance
            .recordQuizAttempt(_score, widget.questions.length);
      } else {
        _currentIndex++;
        _selectedOptionIndex = null;
      }
    });
  }

  void _retryQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _selectedOptionIndex = null;
      _isFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: const Text('Scam Awareness Quiz'),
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
          child: _isFinished
              ? _ResultView(
                  score: _score,
                  total: widget.questions.length,
                  onRetry: _retryQuiz,
                  onBackToDashboard: () => Navigator.of(context).pop(),
                )
              : _buildQuestionView(context),
        ),
      ),
    );
  }

  Widget _buildQuestionView(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final question = _currentQuestion;
    final progress = (_currentIndex + 1) / widget.questions.length;

    return ListView(
      padding: const EdgeInsets.all(ScamoraSpacing.lg),
      children: [
        Row(
          children: [
            Text(
              'Question ${_currentIndex + 1} of ${widget.questions.length}',
              style: textTheme.labelMedium?.copyWith(
                color: ScamoraColors.skyBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: ScamoraSpacing.sm,
                vertical: ScamoraSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: ScamoraColors.deepNavy,
                borderRadius: ScamoraRadius.chip,
                border: Border.all(
                  color: ScamoraColors.emeraldGreen.withValues(alpha: 0.6),
                ),
              ),
              child: Text(
                'Score: $_score',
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
            value: progress,
            minHeight: 8,
            backgroundColor: ScamoraColors.deepNavy,
            valueColor: const AlwaysStoppedAnimation<Color>(
              ScamoraColors.neonCyan,
            ),
          ),
        ),
        const SizedBox(height: ScamoraSpacing.lg),
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: ScamoraSpacing.sm,
              vertical: ScamoraSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: ScamoraColors.electricBlue.withValues(alpha: 0.2),
              borderRadius: ScamoraRadius.chip,
              border: Border.all(color: ScamoraColors.electricBlue),
            ),
            child: Text(
              question.topic,
              style: textTheme.labelMedium?.copyWith(
                color: ScamoraColors.neonCyan,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        const SizedBox(height: ScamoraSpacing.md),
        Text(
          question.question,
          style: textTheme.titleLarge,
        ),
        const SizedBox(height: ScamoraSpacing.lg),
        ...List.generate(question.options.length, (index) {
          final isSelected = _selectedOptionIndex == index;
          final isCorrectOption = index == question.correctIndex;

          Color borderColor = ScamoraColors.electricBlue.withValues(alpha: 0.45);
          Color fillColor = ScamoraColors.deepNavy;
          IconData? trailingIcon;
          Color? trailingColor;

          if (_hasAnswered) {
            if (isCorrectOption) {
              borderColor = ScamoraColors.emeraldGreen;
              fillColor = ScamoraColors.emeraldGreen.withValues(alpha: 0.14);
              trailingIcon = Icons.check_circle_rounded;
              trailingColor = ScamoraColors.emeraldGreen;
            } else if (isSelected) {
              borderColor = ScamoraColors.dangerRed;
              fillColor = ScamoraColors.dangerRed.withValues(alpha: 0.14);
              trailingIcon = Icons.cancel_rounded;
              trailingColor = ScamoraColors.dangerRed;
            }
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: ScamoraSpacing.sm),
            child: InkWell(
              borderRadius: ScamoraRadius.button,
              onTap: _hasAnswered ? null : () => _selectOption(index),
              child: Container(
                padding: const EdgeInsets.all(ScamoraSpacing.md),
                decoration: BoxDecoration(
                  color: fillColor,
                  borderRadius: ScamoraRadius.button,
                  border: Border.all(color: borderColor, width: 1.4),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundColor:
                          ScamoraColors.midnightBlack.withValues(alpha: 0.6),
                      child: Text(
                        String.fromCharCode(65 + index),
                        style: textTheme.labelMedium?.copyWith(
                          color: ScamoraColors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: ScamoraSpacing.md),
                    Expanded(
                      child: Text(
                        question.options[index],
                        style: textTheme.bodyLarge?.copyWith(fontSize: 15),
                      ),
                    ),
                    if (trailingIcon != null) ...[
                      const SizedBox(width: ScamoraSpacing.sm),
                      Icon(trailingIcon, color: trailingColor),
                    ],
                  ],
                ),
              ),
            ),
          );
        }),
        if (_hasAnswered) ...[
          const SizedBox(height: ScamoraSpacing.md),
          Container(
            padding: const EdgeInsets.all(ScamoraSpacing.md),
            decoration: BoxDecoration(
              color: ScamoraColors.deepNavy,
              borderRadius: ScamoraRadius.card,
              border: Border.all(
                color: (_selectedOptionIndex == question.correctIndex
                        ? ScamoraColors.emeraldGreen
                        : ScamoraColors.warningYellow)
                    .withValues(alpha: 0.7),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _selectedOptionIndex == question.correctIndex
                      ? 'Correct!'
                      : 'Explanation',
                  style: textTheme.titleMedium?.copyWith(
                    color: _selectedOptionIndex == question.correctIndex
                        ? ScamoraColors.emeraldGreen
                        : ScamoraColors.warningYellow,
                  ),
                ),
                const SizedBox(height: ScamoraSpacing.xs),
                Text(
                  question.explanation,
                  style: textTheme.bodyMedium?.copyWith(
                    color: ScamoraColors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: ScamoraSpacing.lg),
          ScamoraButton(
            label: _isLastQuestion ? 'See Results' : 'Next',
            onPressed: _handleNext,
          ),
        ],
      ],
    );
  }
}

class _ResultView extends StatelessWidget {
  const _ResultView({
    required this.score,
    required this.total,
    required this.onRetry,
    required this.onBackToDashboard,
  });

  final int score;
  final int total;
  final VoidCallback onRetry;
  final VoidCallback onBackToDashboard;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final percentage = total == 0 ? 0 : ((score / total) * 100).round();

    final String statusTitle;
    final Color statusColor;
    if (percentage >= 80) {
      statusTitle = 'Scam Defense Pro';
      statusColor = ScamoraColors.emeraldGreen;
    } else if (percentage >= 50) {
      statusTitle = 'Good Awareness';
      statusColor = ScamoraColors.neonCyan;
    } else {
      statusTitle = 'Keep Practicing';
      statusColor = ScamoraColors.warningYellow;
    }

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(ScamoraSpacing.lg),
        child: Container(
          padding: const EdgeInsets.all(ScamoraSpacing.xl),
          decoration: BoxDecoration(
            color: ScamoraColors.deepNavy,
            borderRadius: ScamoraRadius.card,
            border: Border.all(color: statusColor.withValues(alpha: 0.65)),
            boxShadow: ScamoraShadows.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                Icons.emoji_events_outlined,
                color: statusColor,
                size: 56,
              ),
              const SizedBox(height: ScamoraSpacing.md),
              Text(
                'Quiz Complete!',
                textAlign: TextAlign.center,
                style: textTheme.headlineMedium,
              ),
              const SizedBox(height: ScamoraSpacing.xs),
              Text(
                statusTitle,
                textAlign: TextAlign.center,
                style: textTheme.titleMedium?.copyWith(color: statusColor),
              ),
              const SizedBox(height: ScamoraSpacing.lg),
              Text(
                '$score / $total ($percentage%)',
                textAlign: TextAlign.center,
                style: textTheme.displaySmall?.copyWith(
                  color: ScamoraColors.white,
                ),
              ),
              const SizedBox(height: ScamoraSpacing.xl),
              ScamoraButton(
                label: 'Retry Quiz',
                onPressed: onRetry,
              ),
              const SizedBox(height: ScamoraSpacing.md),
              ScamoraButton(
                label: 'Back to Dashboard',
                variant: ScamoraButtonVariant.outlined,
                onPressed: onBackToDashboard,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
