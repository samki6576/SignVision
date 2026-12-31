import 'package:flutter/material.dart';
import 'package:untitled3/models/quiz_models.dart';
import 'package:untitled3/services/appwrite_service.dart';
import 'package:untitled3/services/storage_service.dart';

class QuizController extends ChangeNotifier {
  QuizType currentType = QuizType.practice;
  List<QuizQuestion> questions = [];
  int currentIndex = 0;
  int currentScore = 0;
  bool isFinished = false;
  int? selectedAnswerIndex;

  Future<void> startQuiz(QuizType type) async {
    currentType = type;
    currentIndex = 0;
    currentScore = 0;
    isFinished = false;
    selectedAnswerIndex = null;

    final allQuestions = await AppwriteService().fetchQuizQuestions();
    questions = List.from(allQuestions)..shuffle();
    if (questions.length > 10) {
      questions = questions.sublist(0, 10);
    }
    notifyListeners();
  }

  void answerQuestion(int answerIndex) {
    if (selectedAnswerIndex != null) return;
    selectedAnswerIndex = answerIndex;

    final q = questions[currentIndex];
    if (answerIndex == q.correctIndex) {
      currentScore += 1;
    }

    notifyListeners();
  }

  void nextQuestion() {
    if (currentIndex < questions.length - 1) {
      currentIndex += 1;
      selectedAnswerIndex = null;
    } else {
      isFinished = true;
      _saveQuizResults();
    }
    notifyListeners();
  }

  Future<void> _saveQuizResults() async {
    final storage = StorageService();
    if (currentType == QuizType.preTest) {
      await storage.setPreTestScore(currentScore);
    } else if (currentType == QuizType.postTest) {
      await storage.setPostTestScore(currentScore);
    }

    final currentBest = storage.getBestQuizScore();
    final percentScore = ((currentScore / (questions.isNotEmpty ? questions.length : 10)) * 100).toInt();
    if (percentScore > currentBest) {
      await storage.setBestQuizScore(percentScore);
    }
  }
}
