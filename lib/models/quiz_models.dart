enum QuizType { preTest, practice, postTest }
enum QuizMode { recognition, spelling }

class QuizQuestion {
  final String id;
  final String questionText;
  final String targetSign; // letter or word e.g. "A" or "HELLO"
  final QuizMode mode;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestion({
    required this.id,
    required this.questionText,
    required this.targetSign,
    required this.mode,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    return QuizQuestion(
      id: json['\$id'] ?? json['id'] ?? '',
      questionText: json['questionText'] ?? 'Identify the correct sign:',
      targetSign: json['targetSign'] ?? 'A',
      mode: json['mode'] == 'spelling' ? QuizMode.spelling : QuizMode.recognition,
      options: List<String>.from(json['options'] ?? ['A', 'B', 'C', 'D']),
      correctIndex: json['correctIndex'] ?? 0,
      explanation: json['explanation'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'questionText': questionText,
      'targetSign': targetSign,
      'mode': mode.name,
      'options': options,
      'correctIndex': correctIndex,
      'explanation': explanation,
    };
  }
}

class EvaluationRecord {
  final String id;
  final String userName;
  final int preTestScore;
  final int postTestScore;
  final double susScore;
  final int learnedLettersCount;
  final String createdAt;

  const EvaluationRecord({
    required this.id,
    required this.userName,
    required this.preTestScore,
    required this.postTestScore,
    required this.susScore,
    required this.learnedLettersCount,
    required this.createdAt,
  });

  factory EvaluationRecord.fromJson(Map<String, dynamic> json) {
    return EvaluationRecord(
      id: json['\$id'] ?? json['id'] ?? '',
      userName: json['userName'] ?? json['user_name'] ?? 'FYP Evaluator',
      preTestScore: json['preTestScore'] ?? json['pre_test'] ?? 0,
      postTestScore: json['postTestScore'] ?? json['post_test'] ?? 0,
      susScore: (json['susScore'] ?? json['sus_score'] ?? 0.0).toDouble(),
      learnedLettersCount: json['learnedLettersCount'] ?? json['learned_letters'] ?? 0,
      createdAt: json['createdAt'] ?? json['created_at'] ?? DateTime.now().toIso8601String(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_name': userName,
      'pre_test': preTestScore,
      'post_test': postTestScore,
      'sus_score': susScore,
      'learned_letters': learnedLettersCount,
      'created_at': createdAt,
    };
  }
}
