import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:untitled3/models/sign_models.dart';

class AslHandPainter extends CustomPainter {
  final HandPose pose;
  final bool mirror;

  AslHandPainter({required this.pose, this.mirror = false});

  static const Color skin = Color(0xFFF89B6D);
  static const Color skinDark = Color(0xFFE28356);
  static const Color outline = Color(0xFF2E2624);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 300.0;
    canvas.save();
    canvas.translate(size.width / 2, size.height * 0.7);
    canvas.scale(scale * (mirror ? -1 : 1), scale);

    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..color = outline
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fill = Paint()..color = skin;

    canvas.rotate(pose.wristRoll);

    // Palm
    final palmRect = RRect.fromRectAndRadius(
      const Rect.fromLTRB(-45, -60, 45, 20),
      const Radius.circular(22),
    );
    canvas.drawRRect(palmRect, fill);
    canvas.drawRRect(palmRect, stroke);

    // Wrist
    final wrist = RRect.fromRectAndRadius(
      const Rect.fromLTRB(-35, 15, 35, 65),
      const Radius.circular(12),
    );
    canvas.drawRRect(wrist, Paint()..color = skinDark);
    canvas.drawRRect(wrist, stroke);

    // Render 5 Fingers (Thumb, Index, Middle, Ring, Pinky)
    _drawFinger(canvas, pose.thumb, const Offset(-38, -25), -0.6, stroke, isThumb: true);
    _drawFinger(canvas, pose.index, const Offset(-26, -58), -0.15, stroke);
    _drawFinger(canvas, pose.middle, const Offset(-8, -62), 0.0, stroke);
    _drawFinger(canvas, pose.ring, const Offset(10, -58), 0.15, stroke);
    _drawFinger(canvas, pose.pinky, const Offset(28, -52), 0.3, stroke);

    canvas.restore();
  }

  void _drawFinger(
    Canvas canvas,
    FingerPose finger,
    Offset origin,
    double baseAngle,
    Paint stroke, {
    bool isThumb = false,
  }) {
    canvas.save();
    canvas.translate(origin.dx, origin.dy);
    canvas.rotate(baseAngle + finger.splay);

    final length = isThumb ? 45.0 : 65.0;
    final flexLength = length * (1.0 - finger.curl * 0.45);
    final width = isThumb ? 18.0 : 16.0;

    final fingerRect = RRect.fromRectAndRadius(
      Rect.fromLTRB(-width / 2, -flexLength, width / 2, 0),
      Radius.circular(width / 2),
    );

    canvas.drawRRect(fingerRect, Paint()..color = skin);
    canvas.drawRRect(fingerRect, stroke);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant AslHandPainter oldDelegate) =>
      oldDelegate.pose != pose || oldDelegate.mirror != mirror;
}
