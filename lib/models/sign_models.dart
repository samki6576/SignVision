import 'package:flutter/material.dart';

class FingerPose {
  final double curl;   // 0.0 extended -> 1.0 curled
  final double splay;  // lateral spread in radians
  final double bend;   // knuckle bend angle

  const FingerPose({
    this.curl = 0.0,
    this.splay = 0.0,
    this.bend = 0.0,
  });

  static const FingerPose extended = FingerPose();
  static const FingerPose curled = FingerPose(curl: 1.0, bend: 1.2);

  FingerPose copyWith({double? curl, double? splay, double? bend}) {
    return FingerPose(
      curl: curl ?? this.curl,
      splay: splay ?? this.splay,
      bend: bend ?? this.bend,
    );
  }
}

class HandPose {
  final double wristRoll;
  final double wristPitch;
  final double wristYaw;
  final double spread;
  final bool hookedIndex;
  final bool crossedIndex;
  final String trace; // 'none' | 'j' | 'z'
  final FingerPose thumb;
  final FingerPose index;
  final FingerPose middle;
  final FingerPose ring;
  final FingerPose pinky;

  const HandPose({
    this.wristRoll = 0.0,
    this.wristPitch = 0.0,
    this.wristYaw = 0.0,
    this.spread = 0.0,
    this.hookedIndex = false,
    this.crossedIndex = false,
    this.trace = 'none',
    this.thumb = FingerPose.extended,
    this.index = FingerPose.extended,
    this.middle = FingerPose.extended,
    this.ring = FingerPose.extended,
    this.pinky = FingerPose.extended,
  });

  static const HandPose open = HandPose();
  static const HandPose fist = HandPose(
    thumb: FingerPose(curl: 0.8, splay: -0.2),
    index: FingerPose.curled,
    middle: FingerPose.curled,
    ring: FingerPose.curled,
    pinky: FingerPose.curled,
  );
}

class HandPoseTween extends Tween<HandPose> {
  HandPoseTween({super.begin, super.end});

  static double _l(double a, double b, double t) => a + (b - a) * t;

  static FingerPose _lFinger(FingerPose a, FingerPose b, double t) {
    return FingerPose(
      curl: _l(a.curl, b.curl, t),
      splay: _l(a.splay, b.splay, t),
      bend: _l(a.bend, b.bend, t),
    );
  }

  @override
  HandPose lerp(double t) {
    final a = begin ?? HandPose.open;
    final b = end ?? HandPose.open;
    return HandPose(
      wristRoll: _l(a.wristRoll, b.wristRoll, t),
      wristPitch: _l(a.wristPitch, b.wristPitch, t),
      wristYaw: _l(a.wristYaw, b.wristYaw, t),
      spread: _l(a.spread, b.spread, t),
      hookedIndex: b.hookedIndex,
      crossedIndex: b.crossedIndex,
      trace: b.trace,
      thumb: _lFinger(a.thumb, b.thumb, t),
      index: _lFinger(a.index, b.index, t),
      middle: _lFinger(a.middle, b.middle, t),
      ring: _lFinger(a.ring, b.ring, t),
      pinky: _lFinger(a.pinky, b.pinky, t),
    );
  }
}

class SignModel {
  final String id;
  final String letter;
  final String type; // 'letter' | 'conversation'
  final String title;
  final String description;
  final String palmOrientation;
  final HandPose pose;

  const SignModel({
    required this.id,
    required this.letter,
    this.type = 'letter',
    required this.title,
    required this.description,
    this.palmOrientation = 'Facing forward',
    required this.pose,
  });
}
