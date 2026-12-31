import 'package:flutter/material.dart';

class AvatarPose {
  final double torsoY;          // vertical body offset
  final double torsoTilt;       // lean angle
  final double headTilt;        // head tilt
  final double leftShoulder;    // shoulder rotation
  final double leftElbow;       // elbow bend
  final double rightShoulder;   // shoulder rotation
  final double rightElbow;      // elbow bend
  final double rightWrist;      // wrist rotation
  final double leftHip;         // hip angle
  final double leftKnee;        // knee bend
  final double rightHip;        // hip angle
  final double rightKnee;       // knee bend
  final double sitAmount;       // 0.0 standing -> 1.0 sitting on stool
  final double smile;           // 0.0 neutral -> 1.0 big smile
  final double browRaise;       // eyebrow raise
  final double blink;           // 0.0 open -> 1.0 closed
  final double handTraceX;      // motion trace X offset
  final double handTraceY;      // motion trace Y offset
  final bool palmFacingForward; // palm direction indicator
  final bool mouthOpen;         // mouth open expression

  const AvatarPose({
    this.torsoY = 0,
    this.torsoTilt = 0,
    this.headTilt = 0,
    this.leftShoulder = 0.12,
    this.leftElbow = 0.15,
    this.rightShoulder = 0.12,
    this.rightElbow = 0.15,
    this.rightWrist = 0,
    this.leftHip = 0.05,
    this.leftKnee = 0.0,
    this.rightHip = 0.05,
    this.rightKnee = 0.0,
    this.sitAmount = 0,
    this.smile = 0.35,
    this.browRaise = 0,
    this.blink = 0,
    this.handTraceX = 0,
    this.handTraceY = 0,
    this.palmFacingForward = true,
    this.mouthOpen = false,
  });

  static const AvatarPose neutral = AvatarPose();

  static const AvatarPose sitting = AvatarPose(
    torsoY: 52,
    sitAmount: 1.0,
    leftHip: -1.15,
    rightHip: 1.15,
    leftKnee: 1.15,
    rightKnee: -1.15,
    leftShoulder: 0.35,
    leftElbow: 0.95,
    rightShoulder: 0.35,
    rightElbow: 0.95,
    smile: 0.25,
  );

  static const AvatarPose hiPose = AvatarPose(
    rightShoulder: -2.35,
    rightElbow: -0.55,
    rightWrist: 0.2,
    smile: 0.9,
    browRaise: 0.6,
    headTilt: -0.05,
  );

  static const AvatarPose thankYouPose = AvatarPose(
    rightShoulder: -1.8,
    rightElbow: -0.9,
    headTilt: 0.1,
    smile: 0.8,
    handTraceY: -10,
  );

  static const AvatarPose pleasePose = AvatarPose(
    rightShoulder: -1.2,
    rightElbow: -1.2,
    smile: 0.6,
    handTraceX: 12,
  );

  static const AvatarPose sorryPose = AvatarPose(
    rightShoulder: -1.3,
    rightElbow: -1.1,
    smile: 0.1,
    browRaise: 0.4,
  );

  static const AvatarPose helpPose = AvatarPose(
    leftShoulder: -1.0,
    leftElbow: -1.1,
    rightShoulder: -1.4,
    rightElbow: -0.8,
    smile: 0.5,
  );

  AvatarPose copyWith({
    double? torsoY,
    double? torsoTilt,
    double? headTilt,
    double? leftShoulder,
    double? leftElbow,
    double? rightShoulder,
    double? rightElbow,
    double? rightWrist,
    double? leftHip,
    double? leftKnee,
    double? rightHip,
    double? rightKnee,
    double? sitAmount,
    double? smile,
    double? browRaise,
    double? blink,
    double? handTraceX,
    double? handTraceY,
    bool? palmFacingForward,
    bool? mouthOpen,
  }) {
    return AvatarPose(
      torsoY: torsoY ?? this.torsoY,
      torsoTilt: torsoTilt ?? this.torsoTilt,
      headTilt: headTilt ?? this.headTilt,
      leftShoulder: leftShoulder ?? this.leftShoulder,
      leftElbow: leftElbow ?? this.leftElbow,
      rightShoulder: rightShoulder ?? this.rightShoulder,
      rightElbow: rightElbow ?? this.rightElbow,
      rightWrist: rightWrist ?? this.rightWrist,
      leftHip: leftHip ?? this.leftHip,
      leftKnee: leftKnee ?? this.leftKnee,
      rightHip: rightHip ?? this.rightHip,
      rightKnee: rightKnee ?? this.rightKnee,
      sitAmount: sitAmount ?? this.sitAmount,
      smile: smile ?? this.smile,
      browRaise: browRaise ?? this.browRaise,
      blink: blink ?? this.blink,
      handTraceX: handTraceX ?? this.handTraceX,
      handTraceY: handTraceY ?? this.handTraceY,
      palmFacingForward: palmFacingForward ?? this.palmFacingForward,
      mouthOpen: mouthOpen ?? this.mouthOpen,
    );
  }
}

class AvatarPoseTween extends Tween<AvatarPose> {
  AvatarPoseTween({super.begin, super.end});

  static double _l(double a, double b, double t) => a + (b - a) * t;

  @override
  AvatarPose lerp(double t) {
    final a = begin ?? AvatarPose.neutral;
    final b = end ?? AvatarPose.neutral;
    return AvatarPose(
      torsoY: _l(a.torsoY, b.torsoY, t),
      torsoTilt: _l(a.torsoTilt, b.torsoTilt, t),
      headTilt: _l(a.headTilt, b.headTilt, t),
      leftShoulder: _l(a.leftShoulder, b.leftShoulder, t),
      leftElbow: _l(a.leftElbow, b.leftElbow, t),
      rightShoulder: _l(a.rightShoulder, b.rightShoulder, t),
      rightElbow: _l(a.rightElbow, b.rightElbow, t),
      rightWrist: _l(a.rightWrist, b.rightWrist, t),
      leftHip: _l(a.leftHip, b.leftHip, t),
      leftKnee: _l(a.leftKnee, b.leftKnee, t),
      rightHip: _l(a.rightHip, b.rightHip, t),
      rightKnee: _l(a.rightKnee, b.rightKnee, t),
      sitAmount: _l(a.sitAmount, b.sitAmount, t),
      smile: _l(a.smile, b.smile, t),
      browRaise: _l(a.browRaise, b.browRaise, t),
      blink: _l(a.blink, b.blink, t),
      handTraceX: _l(a.handTraceX, b.handTraceX, t),
      handTraceY: _l(a.handTraceY, b.handTraceY, t),
      palmFacingForward: b.palmFacingForward,
      mouthOpen: b.mouthOpen,
    );
  }
}
