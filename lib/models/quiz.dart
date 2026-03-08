class Quiz {
  final int id;
  final String title;
  final String description;
  final String category; // 'first_aid', 'safety', 'communication', etc.
  final String imagePath; // Path to image in assets
  final List<QuizQuestion> questions;
  final int points;
  final String difficulty; // 'beginner', 'intermediate', 'advanced'

  Quiz({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.imagePath,
    required this.questions,
    required this.points,
    required this.difficulty,
  });
}

class QuizQuestion {
  final String question;
  final String? imagePath; // Optional image for the question
  final List<String> options;
  final int correctAnswerIndex; // 0-based index
  final String explanation;

  QuizQuestion({
    required this.question,
    this.imagePath,
    required this.options,
    required this.correctAnswerIndex,
    required this.explanation,
  });
}

class QuizResult {
  final int score;
  final int totalQuestions;
  final int correctAnswers;
  final List<int> userAnswers;
  final List<int> correctAnswersList;
  final DateTime completedAt;

  QuizResult({
    required this.score,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.userAnswers,
    required this.correctAnswersList,
    required this.completedAt,
  });

  double get percentage => (correctAnswers / totalQuestions) * 100;
  bool get passed => percentage >= 70;
}
