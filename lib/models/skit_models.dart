class SkitStep {
  final String actionName; // e.g. 'HI', 'SIT', 'WAVE_SITTING', 'STAND'
  final String label;
  final int durationMs;

  const SkitStep({
    required this.actionName,
    required this.label,
    this.durationMs = 1200,
  });
}

class SkitModel {
  final String id;
  final String title;
  final String description;
  final List<SkitStep> steps;

  const SkitModel({
    required this.id,
    required this.title,
    required this.description,
    required this.steps,
  });
}
