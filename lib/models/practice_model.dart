class TracingScore {
  final String letter;
  final double accuracyScore; // 0.0 - 100.0 %
  final int xpEarned;
  final int stars; // 1, 2, or 3
  final String feedback;

  TracingScore({
    required this.letter,
    required this.accuracyScore,
    required this.xpEarned,
    required this.stars,
    required this.feedback,
  });
}

class BadgeModel {
  final String id;
  final String title;
  final String description;
  final String iconName;
  final bool isUnlocked;
  final String unlockedDate;

  BadgeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
    this.isUnlocked = false,
    this.unlockedDate = '',
  });
}
