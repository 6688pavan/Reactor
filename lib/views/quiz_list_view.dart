import 'package:flutter/material.dart';
import '../services/language_service.dart';
import '../models/quiz.dart';
import '../data/quiz_data.dart';
import 'quiz_view.dart';

class QuizListView extends StatefulWidget {
  final String? category;
  final String? difficulty;
  final bool isCitizen;

  const QuizListView({
    Key? key,
    this.category,
    this.difficulty,
    this.isCitizen = false,
  }) : super(key: key);

  @override
  State<QuizListView> createState() => _QuizListViewState();
}

class _QuizListViewState extends State<QuizListView> {
  List<Quiz> get _quizzes {
    List<Quiz> quizzes = allQuizzes;
    if (widget.category != null) {
      quizzes = getQuizzesByCategory(widget.category!);
    }
    if (widget.difficulty != null) {
      quizzes = quizzes.where((q) => q.difficulty == widget.difficulty).toList();
    }
    return quizzes;
  }

  void _onLocaleChange() => setState(() {});

  @override
  void initState() {
    super.initState();
    LanguageService().currentLocale.addListener(_onLocaleChange);
  }

  @override
  void dispose() {
    LanguageService().currentLocale.removeListener(_onLocaleChange);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final quizzes = _quizzes;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isCitizen ? LanguageService().tr('rexs_quizzes') : LanguageService().tr('training_quizzes')),
        backgroundColor: widget.isCitizen ? Colors.purple : Colors.blue,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: quizzes.isEmpty
          ? Center(
              child: Text(LanguageService().tr('No quizzes available')),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: quizzes.length,
              itemBuilder: (context, index) {
                final quiz = quizzes[index];
                return _QuizCard(
                  quiz: quiz,
                  isCitizen: widget.isCitizen,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => QuizView(
                          quiz: quiz,
                          onComplete: (result) {
                            // Show completion message
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  result.passed
                                      ? 'Congratulations! You earned ${quiz.points} points!'
                                      : 'You earned ${quiz.points ~/ 2} points. Keep practicing!',
                                ),
                                backgroundColor: result.passed
                                    ? Colors.green
                                    : Colors.orange,
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}

class _QuizCard extends StatelessWidget {
  final Quiz quiz;
  final bool isCitizen;
  final VoidCallback onTap;

  const _QuizCard({
    required this.quiz,
    required this.isCitizen,
    required this.onTap,
  });

  Color _getDifficultyColor() {
    switch (quiz.difficulty) {
      case 'beginner':
        return Colors.green;
      case 'intermediate':
        return Colors.orange;
      case 'advanced':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Image
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey.shade200,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    quiz.imagePath,
                    fit: BoxFit.cover,
                    width: 80,
                    height: 80,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 80,
                        height: 80,
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.quiz, size: 40, color: Colors.grey),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            quiz.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getDifficultyColor().withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            quiz.difficulty.toUpperCase(),
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: _getDifficultyColor(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      quiz.description,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.black87,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.help_outline,
                          size: 14,
                          color: Colors.black54,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${quiz.questions.length} questions',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Icon(
                          Icons.stars,
                          size: 14,
                          color: Colors.amber,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${quiz.points} points',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.amber.shade700,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
