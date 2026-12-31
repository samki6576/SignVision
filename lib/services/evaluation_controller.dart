import 'package:flutter/material.dart';
import 'package:untitled3/models/quiz_models.dart';
import 'package:untitled3/services/appwrite_service.dart';
import 'package:untitled3/services/storage_service.dart';

class EvaluationController extends ChangeNotifier {
  final List<int> susAnswers = List.filled(10, 3); // Default rating 3 (Neutral)
  String evaluatorName = 'FYP Evaluator';

  final List<String> susQuestions = const [
    '1. I think that I would like to use Sign Vision frequently for ASL learning.',
    '2. I found Sign Vision unnecessarily complex.',
    '3. I thought Sign Vision was easy to use.',
    '4. I think that I would need the support of a technical person to be able to use Sign Vision.',
    '5. I found the various functions in Sign Vision were well integrated.',
    '6. I thought there was too much inconsistency in Sign Vision.',
    '7. I would imagine that most people would learn to use Sign Vision very quickly.',
    '8. I found Sign Vision very cumbersome to use.',
    '9. I felt very confident using Sign Vision.',
    '10. I needed to learn a lot of things before I could get going with Sign Vision.',
  ];

  void setSusAnswer(int index, int rating) {
    susAnswers[index] = rating;
    notifyListeners();
  }

  /// Calculates System Usability Scale (SUS) score 0-100
  double computeSusScore() {
    double scoreSum = 0;
    for (int i = 0; i < 10; i++) {
      if (i % 2 == 0) {
        // Odd questions (1, 3, 5, 7, 9): Score - 1
        scoreSum += (susAnswers[i] - 1);
      } else {
        // Even questions (2, 4, 6, 8, 10): 5 - Score
        scoreSum += (5 - susAnswers[i]);
      }
    }
    return scoreSum * 2.5;
  }

  Future<EvaluationRecord> submitEvaluation() async {
    final storage = StorageService();
    final susScore = computeSusScore();

    await storage.setLastSusScore(susScore);

    final record = EvaluationRecord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userName: evaluatorName,
      preTestScore: storage.getPreTestScore(),
      postTestScore: storage.getPostTestScore(),
      susScore: susScore,
      learnedLettersCount: storage.getLearnedLettersCount(),
      createdAt: DateTime.now().toIso8601String(),
    );

    await AppwriteService().saveEvaluation(record);
    notifyListeners();
    return record;
  }
}
