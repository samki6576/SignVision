import 'dart:async';
import 'package:flutter/material.dart';
import 'package:untitled3/data/default_sign_data.dart';
import 'package:untitled3/models/sign_models.dart';

class SignController extends ChangeNotifier {
  Map<String, SignModel>? data;
  HandPose currentPose = HandPose.open;
  String? currentLetter;
  bool isBusy = false;

  int _runId = 0;

  Future<void> load() async {
    data = DefaultSignData.getSigns();
    notifyListeners();
  }

  void showLetter(String letter) {
    _runId++;
    final sign = data?[letter.toUpperCase()];
    if (sign != null) {
      currentPose = sign.pose;
      currentLetter = sign.letter;
      notifyListeners();
    }
  }

  Future<void> playText(
    String text, {
    void Function(String)? onRiveTrigger,
    void Function(bool)? onSitChanged,
    double speed = 1.0,
  }) async {
    final run = ++_runId;
    isBusy = true;
    notifyListeners();

    final letters = text.toUpperCase().replaceAll(RegExp(r'[^A-Z]'), '');

    for (int i = 0; i < letters.length; i++) {
      if (run != _runId) return;
      final char = letters[i];
      showLetter(char);
      await Future.delayed(Duration(milliseconds: (750 / speed).round()));
    }

    if (run == _runId) {
      isBusy = false;
      notifyListeners();
    }
  }
}
