import 'package:material_ui/material_ui.dart';
import 'package:scamora/data/scam_categories.dart';

class QuizAttemptRecord {
  const QuizAttemptRecord({
    required this.score,
    required this.total,
  });

  final int score;
  final int total;

  int get percentage => total == 0 ? 0 : ((score / total) * 100).round();
}

/// Tracks completed scam topics, quiz attempts, scores, and overall learning progress.
class LearningProgressService extends ChangeNotifier {
  LearningProgressService._();

  static final LearningProgressService instance = LearningProgressService._();

  final Set<String> _completedTopicIds = {};
  final List<QuizAttemptRecord> _quizAttempts = [];

  Set<String> get completedTopicIds => Set.unmodifiable(_completedTopicIds);
  List<QuizAttemptRecord> get quizAttempts => List.unmodifiable(_quizAttempts);

  int get completedTopicsCount => _completedTopicIds.length;
  int get totalTopicsCount => scamCategories.length;
  int get quizAttemptsCount => _quizAttempts.length;

  double get topicCompletionRatio =>
      totalTopicsCount == 0 ? 0.0 : completedTopicsCount / totalTopicsCount;

  int get topicCompletionPercentage => (topicCompletionRatio * 100).round();

  int get bestQuizPercentage {
    if (_quizAttempts.isEmpty) {
      return 0;
    }
    return _quizAttempts
        .map((attempt) => attempt.percentage)
        .reduce((a, b) => a > b ? a : b);
  }

  int get averageQuizPercentage {
    if (_quizAttempts.isEmpty) {
      return 0;
    }
    final totalPct = _quizAttempts.fold<int>(
      0,
      (sum, attempt) => sum + attempt.percentage,
    );
    return (totalPct / _quizAttempts.length).round();
  }

  bool isTopicCompleted(String topicId) => _completedTopicIds.contains(topicId);

  void markTopicCompleted(String topicId) {
    if (_completedTopicIds.add(topicId)) {
      notifyListeners();
    }
  }

  void toggleTopicCompleted(String topicId) {
    if (!_completedTopicIds.add(topicId)) {
      _completedTopicIds.remove(topicId);
    }
    notifyListeners();
  }

  void recordQuizAttempt(int score, int total) {
    _quizAttempts.add(QuizAttemptRecord(score: score, total: total));
    notifyListeners();
  }

  @visibleForTesting
  void reset() {
    _completedTopicIds.clear();
    _quizAttempts.clear();
    notifyListeners();
  }
}
