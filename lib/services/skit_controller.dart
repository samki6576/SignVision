import 'dart:async';
import 'package:flutter/material.dart';
import 'package:untitled3/models/avatar_models.dart';
import 'package:untitled3/services/sign_controller.dart';

class SkitController extends ChangeNotifier {
  final SignController handController = SignController();

  AvatarPose avatarPose = AvatarPose.neutral;
  String status = 'Ready';
  bool isSitting = false;
  bool isBusy = false;

  int _runId = 0;

  Future<void> init() async {
    await handController.load();
    notifyListeners();
  }

  void _cancel() => _runId++;

  Future<void> _wait(int ms, int run) async {
    await Future.delayed(Duration(milliseconds: ms));
    if (run != _runId) throw _Cancelled();
  }

  void _setPose(AvatarPose pose, String msg) {
    avatarPose = pose;
    status = msg;
    notifyListeners();
  }

  Future<void> doHi({double speed = 1.0}) async {
    _cancel();
    final run = ++_runId;
    isBusy = true;

    try {
      final base = isSitting ? AvatarPose.sitting : AvatarPose.neutral;
      final wavingBase = base.copyWith(
        rightShoulder: -2.35,
        rightElbow: -0.55,
        smile: 0.95,
        browRaise: 0.7,
        headTilt: -0.06,
      );

      _setPose(wavingBase, 'Hi! 👋');
      await _wait((450 / speed).round(), run);

      // Wave hand 3 times
      for (int i = 0; i < 3; i++) {
        if (run != _runId) return;
        _setPose(wavingBase.copyWith(rightWrist: -0.55), 'Waving...');
        await _wait((220 / speed).round(), run);
        _setPose(wavingBase.copyWith(rightWrist: 0.55), 'Waving...');
        await _wait((220 / speed).round(), run);
      }

      _setPose(base, isSitting ? 'Sitting' : 'Idle');
    } on _Cancelled {
      // cancelled
    } finally {
      if (run == _runId) {
        isBusy = false;
        notifyListeners();
      }
    }
  }

  Future<void> doSit() async {
    _cancel();
    isSitting = true;
    _setPose(AvatarPose.sitting, 'Sitting');
    notifyListeners();
  }

  Future<void> doStand() async {
    _cancel();
    isSitting = false;
    _setPose(AvatarPose.neutral, 'Standing');
    notifyListeners();
  }

  /// Full skit: Hi -> Sit -> Wave while sitting -> Stand
  Future<void> runGreetingSkit({double speed = 1.0}) async {
    _cancel();
    final run = ++_runId;
    isBusy = true;
    isSitting = false;

    try {
      _setPose(AvatarPose.neutral, 'Skit started');
      await _wait((500 / speed).round(), run);

      // 1. Wave Hi
      await doHi(speed: speed);
      if (run != _runId) return;

      // 2. Sit down
      isSitting = true;
      _setPose(AvatarPose.sitting, 'Skit: sitting down');
      await _wait((1200 / speed).round(), run);

      // 3. Wave while sitting
      await doHi(speed: speed);
      if (run != _runId) return;

      // 4. Stand back up
      isSitting = false;
      _setPose(AvatarPose.neutral, 'Skit: standing up');
      await _wait((900 / speed).round(), run);

      _setPose(AvatarPose.neutral, 'Skit finished');
    } on _Cancelled {
      // cancelled
    } finally {
      if (run == _runId) {
        isBusy = false;
        notifyListeners();
      }
    }
  }

  Future<void> playText(String text, {double speed = 1.0}) async {
    final upper = text.trim().toUpperCase();
    if (upper.isEmpty) return;

    if (upper == 'HI' || upper == 'HELLO') {
      await doHi(speed: speed);
      return;
    }
    if (upper == 'SIT') {
      await doSit();
      return;
    }
    if (upper == 'STAND') {
      await doStand();
      return;
    }
    if (upper == 'SKIT') {
      await runGreetingSkit(speed: speed);
      return;
    }

    // Otherwise fingerspell on the close-up hand
    await handController.playText(
      upper,
      onRiveTrigger: (_) {},
      onSitChanged: (s) => s ? doSit() : doStand(),
      speed: speed,
    );
    notifyListeners();
  }
}

class _Cancelled implements Exception {}
