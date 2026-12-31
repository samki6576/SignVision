class EvaluationSummary {
  final int preTestScore;
  final int postTestScore;
  final double susScore;
  final int learnedLettersCount;
  final String userName;
  final String date;

  const EvaluationSummary({
    required this.preTestScore,
    required this.postTestScore,
    required this.susScore,
    required this.learnedLettersCount,
    required this.userName,
    required this.date,
  });

  String toReportText() {
    return '''
==================================================
        SIGN VISION - FYP EVALUATION REPORT
==================================================
Date: $date
Evaluator: $userName

1. LEARNING PERFORMANCE METRICS:
   - Pre-Test Score:  $preTestScore / 10 (${(preTestScore * 10)}%)
   - Post-Test Score: $postTestScore / 10 (${(postTestScore * 10)}%)
   - Score Gain:      +${postTestScore - preTestScore} points (${((postTestScore - preTestScore) * 10)}% improvement)
   - Letters Mastered: $learnedLettersCount / 26

2. SYSTEM USABILITY SCALE (SUS) RESULTS:
   - SUS Score:       ${susScore.toStringAsFixed(1)} / 100
   - Usability Grade: ${_getGrade(susScore)}
   - Interpretation:  ${_getInterpretation(susScore)}

3. ARCHITECTURE SUMMARY:
   - Rendering: Procedural 2D Kinematic Canvas (0 Rive/Asset dependencies)
   - Backend: Appwrite Cloud DB (Offline Fallback & Local Storage Sync)
   - Platform: Flutter Cross-Platform (Android, Web, Desktop)
==================================================
''';
  }

  static String _getGrade(double score) {
    if (score >= 85) return 'A+ (Exceptional)';
    if (score >= 80) return 'A (Excellent)';
    if (score >= 70) return 'B (Good)';
    if (score >= 60) return 'C (OK)';
    return 'D (Needs Improvement)';
  }

  static String _getInterpretation(double score) {
    if (score >= 80.3) return 'Users highly approve of the application usability.';
    if (score >= 68.0) return 'Above average usability threshold.';
    return 'Below average usability; requires design refinement.';
  }
}
