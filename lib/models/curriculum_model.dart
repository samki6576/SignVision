import 'package:flutter/material.dart';

class ModuleModel {
  final String id;
  final String title;
  final String description;
  final int order;
  final bool isUnlocked;
  final bool isCompleted;
  final double progressPercent;
  final List<LetterModel> letters;

  ModuleModel({
    required this.id,
    required this.title,
    required this.description,
    required this.order,
    this.isUnlocked = true,
    this.isCompleted = false,
    this.progressPercent = 0.0,
    required this.letters,
  });
}

class LetterModel {
  final String id;
  final String char;
  final String description;
  final String visualTip;
  final double masteryPercent;
  final List<List<Offset>> defaultStrokes; // Guide stroke points normalized 0.0 to 1.0

  LetterModel({
    required this.id,
    required this.char,
    required this.description,
    required this.visualTip,
    this.masteryPercent = 0.0,
    required this.defaultStrokes,
  });
}
