import 'package:flutter/material.dart';
import '../services/language_service.dart';
import '../models/quiz.dart';

class QuizView extends StatefulWidget {
  final Quiz quiz;
  final Function(QuizResult)? onComplete;

  const QuizView({
    Key? key,
    required this.quiz,
    this.onComplete,
  }) : super(key: key);

  @override
  State<QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<QuizView> {
  int currentQuestionIndex = 0;
  List<int?> userAnswers = [];
  bool showResult = false;

  void _onLocaleChange() => setState(() {});

  @override
  void initState() {
    super.initState();
    userAnswers = List.filled(widget.quiz.questions.length, null);
    LanguageService().currentLocale.addListener(_onLocaleChange);
  }

  @override
  void dispose() {
    LanguageService().currentLocale.removeListener(_onLocaleChange);
    super.dispose();
  }

  void selectAnswer(int answerIndex) {
    if (showResult) return;
    
    setState(() {
      userAnswers[currentQuestionIndex] = answerIndex;
    });

    // Auto-advance after a short delay
    Future.delayed(const Duration(milliseconds: 500), () {
      if (currentQuestionIndex < widget.quiz.questions.length - 1) {
        setState(() {
          currentQuestionIndex++;
        });
      } else {
        _finishQuiz();
      }
    });
  }

  void _finishQuiz() {
    final result = _calculateResult();
    setState(() {
      showResult = true;
    });
    
    if (widget.onComplete != null) {
      widget.onComplete!(result);
    }
  }

  QuizResult _calculateResult() {
    int correct = 0;
    List<int> correctAnswersList = [];
    
    for (int i = 0; i < widget.quiz.questions.length; i++) {
      final correctIndex = widget.quiz.questions[i].correctAnswerIndex;
      correctAnswersList.add(correctIndex);
      if (userAnswers[i] == correctIndex) {
        correct++;
      }
    }

    final score = ((correct / widget.quiz.questions.length) * 100).round();
    
    return QuizResult(
      score: score,
      totalQuestions: widget.quiz.questions.length,
      correctAnswers: correct,
      userAnswers: userAnswers.map((a) => a ?? -1).toList(),
      correctAnswersList: correctAnswersList,
      completedAt: DateTime.now(),
    );
  }

  void _goToQuestion(int index) {
    setState(() {
      currentQuestionIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showResult) {
      final result = _calculateResult();
      return _buildResultScreen(result);
    }

    final question = widget.quiz.questions[currentQuestionIndex];
    final progress = (currentQuestionIndex + 1) / widget.quiz.questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.quiz.title),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          // Progress bar
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.purple.shade50,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Question ${currentQuestionIndex + 1} of ${widget.quiz.questions.length}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '${(progress * 100).toInt()}%',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.grey.shade300,
                  color: Colors.purple,
                  minHeight: 8,
                ),
              ],
            ),
          ),
          // Question
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Question image if available
                  if (question.imagePath != null)
                    Container(
                      width: double.infinity,
                      height: 200,
                      margin: const EdgeInsets.only(bottom: 20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.grey.shade200,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          question.imagePath!,
                          fit: BoxFit.contain,
                          width: double.infinity,
                          height: 200,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: double.infinity,
                              height: 200,
                              color: Colors.grey.shade300,
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
                                    const SizedBox(height: 8),
                                    Text(LanguageService().tr('Image not found'), style: const TextStyle(color: Colors.grey)),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  // Question text
                  Text(
                    question.question,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Answer options
                  ...question.options.asMap().entries.map((entry) {
                    final index = entry.key;
                    final option = entry.value;
                    final isSelected = userAnswers[currentQuestionIndex] == index;
                    final isCorrect = index == question.correctAnswerIndex;
                    final showCorrect = userAnswers[currentQuestionIndex] != null;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => selectAnswer(index),
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: isSelected
                                    ? (isCorrect ? Colors.green : Colors.red)
                                    : Colors.grey.shade300,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(12),
                              color: isSelected
                                  ? (isCorrect
                                      ? Colors.green.shade50
                                      : Colors.red.shade50)
                                  : Colors.white,
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isSelected
                                        ? (isCorrect ? Colors.green : Colors.red)
                                        : Colors.grey.shade300,
                                  ),
                                  child: isSelected
                                      ? const Icon(
                                          Icons.check,
                                          color: Colors.white,
                                          size: 16,
                                        )
                                      : null,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    option,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: isSelected
                                          ? (isCorrect
                                              ? Colors.green.shade900
                                              : Colors.red.shade900)
                                          : Colors.black87,
                                      fontWeight: isSelected
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                    ),
                                  ),
                                ),
                                if (showCorrect && isCorrect)
                                  const Icon(
                                    Icons.check_circle,
                                    color: Colors.green,
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                  // Explanation (shown after answering)
                  if (userAnswers[currentQuestionIndex] != null) ...[
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.blue.shade200),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.info_outline, color: Colors.blue),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              question.explanation,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.blue,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          // Navigation buttons
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (currentQuestionIndex > 0)
                  OutlinedButton.icon(
                    onPressed: () => _goToQuestion(currentQuestionIndex - 1),
                    icon: const Icon(Icons.arrow_back),
                    label: Text(LanguageService().tr('Previous')),
                  )
                else
                  const SizedBox(),
                if (currentQuestionIndex < widget.quiz.questions.length - 1)
                  ElevatedButton.icon(
                    onPressed: userAnswers[currentQuestionIndex] == null
                        ? null
                        : () => _goToQuestion(currentQuestionIndex + 1),
                    icon: const Icon(Icons.arrow_forward),
                    label: Text(LanguageService().tr('Next')),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      foregroundColor: Colors.white,
                    ),
                  )
                else
                  ElevatedButton.icon(
                    onPressed: userAnswers[currentQuestionIndex] == null
                        ? null
                        : _finishQuiz,
                    icon: const Icon(Icons.check),
                    label: Text(LanguageService().tr('Finish Quiz')),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultScreen(QuizResult result) {
    return Scaffold(
      appBar: AppBar(
        title: Text(LanguageService().tr('Quiz Results')),
        backgroundColor: result.passed ? Colors.green : Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Result icon
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: result.passed ? Colors.green.shade100 : Colors.orange.shade100,
              ),
              child: Icon(
                result.passed ? Icons.emoji_events : Icons.refresh,
                size: 60,
                color: result.passed ? Colors.green : Colors.orange,
              ),
            ),
            const SizedBox(height: 24),
            // Score
            Text(
              '${result.score}%',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: result.passed ? Colors.green : Colors.orange,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              result.passed ? 'Congratulations! You Passed!' : 'Keep Practicing!',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${result.correctAnswers} out of ${result.totalQuestions} correct',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 32),
            // Detailed results
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(LanguageService().tr('Question Review')),
                    const SizedBox(height: 16),
                    ...widget.quiz.questions.asMap().entries.map((entry) {
                      final index = entry.key;
                      final question = entry.value;
                      final userAnswer = result.userAnswers[index];
                      final isCorrect = userAnswer == question.correctAnswerIndex;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isCorrect
                              ? Colors.green.shade50
                              : Colors.red.shade50,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isCorrect
                                ? Colors.green.shade200
                                : Colors.red.shade200,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  isCorrect
                                      ? Icons.check_circle
                                      : Icons.cancel,
                                  color: isCorrect ? Colors.green : Colors.red,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Q${index + 1}: ${question.question}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (!isCorrect) ...[
                              const SizedBox(height: 8),
                              Text(
                                'Your answer: ${question.options[userAnswer]}',
                                style: TextStyle(
                                  color: Colors.red.shade700,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                'Correct answer: ${question.options[question.correctAnswerIndex]}',
                                style: TextStyle(
                                  color: Colors.green.shade700,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Points earned
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.stars, color: Colors.amber),
                  const SizedBox(width: 8),
                  Text(
                    'Points Earned: ${result.passed ? widget.quiz.points : (widget.quiz.points ~/ 2)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        currentQuestionIndex = 0;
                        userAnswers = List.filled(
                          widget.quiz.questions.length,
                          null,
                        );
                        showResult = false;
                      });
                    },
                    child: Text(LanguageService().tr('Retake Quiz')),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(LanguageService().tr('Back to Training')),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
