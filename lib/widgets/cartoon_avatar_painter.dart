import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:untitled3/models/avatar_models.dart';

class CartoonAvatarPainter extends CustomPainter {
  final AvatarPose pose;

  CartoonAvatarPainter({required this.pose});

  static const Color skin = Color(0xFFF89B6D);
  static const Color skinLight = Color(0xFFFBB675);
  static const Color hoodie = Color(0xFF10B981); // Sign Vision Emerald Green
  static const Color hoodieDark = Color(0xFF059669);
  static const Color pants = Color(0xFF1E293B);
  static const Color pantsDark = Color(0xFF0F172A);
  static const Color hair = Color(0xFF2A221E);
  static const Color shoe = Color(0xFF8C5E34);
  static const Color outline = Color(0xFF2E2624);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 360.0;
    canvas.save();
    canvas.translate(size.width / 2, size.height * 0.58);
    canvas.scale(scale);

    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..color = outline
      ..strokeWidth = 3.0
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    // If sitting, draw stool behind character
    if (pose.sitAmount > 0.05) {
      _drawStool(canvas, stroke);
    }

    final hipY = pose.torsoY;

    // LEGS
    canvas.save();
    canvas.translate(-18, hipY + 8);
    canvas.rotate(pose.leftHip * 0.55);
    _drawLeg(canvas, pose.leftKnee * 0.65, stroke, false);
    canvas.restore();

    canvas.save();
    canvas.translate(18, hipY + 8);
    canvas.rotate(pose.rightHip * 0.55);
    _drawLeg(canvas, pose.rightKnee * 0.65, stroke, true);
    canvas.restore();

    // TORSO + HEAD
    canvas.save();
    canvas.translate(0, hipY * 0.55);
    canvas.rotate(pose.torsoTilt);

    // Left arm
    canvas.save();
    canvas.translate(-52, -98);
    canvas.rotate(pose.leftShoulder);
    _drawArm(canvas, pose.leftElbow, stroke, false);
    canvas.restore();

    // Hoodie torso
    final torsoRect = RRect.fromRectAndRadius(
      const Rect.fromLTRB(-54, -128, 54, 14),
      const Radius.circular(26),
    );
    canvas.drawRRect(torsoRect, Paint()..color = hoodie);
    canvas.drawRRect(torsoRect, stroke);

    // Hood / collar details
    canvas.drawLine(const Offset(-18, -122), const Offset(-8, -80), stroke);
    canvas.drawLine(const Offset(18, -122), const Offset(8, -80), stroke);
    canvas.drawCircle(const Offset(-18, -45), 4, Paint()..color = hoodieDark);
    canvas.drawCircle(const Offset(18, -45), 4, Paint()..color = hoodieDark);
    canvas.drawCircle(const Offset(-18, -70), 4, Paint()..color = hoodieDark);
    canvas.drawCircle(const Offset(18, -70), 4, Paint()..color = hoodieDark);

    // Right arm
    canvas.save();
    canvas.translate(52, -98);
    canvas.rotate(pose.rightShoulder);
    _drawArm(canvas, pose.rightElbow, stroke, true);
    canvas.restore();

    // Neck
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTRB(-13, -144, 13, -120),
        const Radius.circular(6),
      ),
      Paint()..color = skin,
    );

    // Head
    canvas.save();
    canvas.translate(0, -184);
    canvas.rotate(pose.headTilt);
    _drawHead(canvas, stroke);
    canvas.restore();

    canvas.restore(); // end torso/head

    canvas.restore();
  }

  void _drawStool(Canvas canvas, Paint stroke) {
    final alpha = (pose.sitAmount.clamp(0.0, 1.0) * 255).round();
    final wood = Paint()..color = const Color(0xFF8D6E63).withAlpha(alpha);
    final woodDark = Paint()..color = const Color(0xFF6D4C41).withAlpha(alpha);

    final seat = RRect.fromRectAndRadius(
      const Rect.fromLTRB(-58, 28, 58, 48),
      const Radius.circular(8),
    );
    canvas.drawRRect(seat, wood);
    canvas.drawRRect(seat, stroke);

    canvas.drawRect(const Rect.fromLTRB(-44, 48, -34, 115), woodDark);
    canvas.drawRect(const Rect.fromLTRB(34, 48, 44, 115), woodDark);
  }

  void _drawLeg(Canvas canvas, double kneeAngle, Paint stroke, bool rightSide) {
    // Upper leg / pants
    final upper = RRect.fromRectAndRadius(
      const Rect.fromLTRB(-17, 0, 17, 66),
      const Radius.circular(10),
    );
    canvas.drawRRect(upper, Paint()..color = pants);
    canvas.drawRRect(upper, stroke);

    // Lower leg
    canvas.save();
    canvas.translate(0, 62);
    canvas.rotate(kneeAngle);

    final lower = RRect.fromRectAndRadius(
      const Rect.fromLTRB(-15, 0, 15, 56),
      const Radius.circular(10),
    );
    canvas.drawRRect(lower, Paint()..color = pantsDark);
    canvas.drawRRect(lower, stroke);

    // Shoe
    final shoeRect = RRect.fromRectAndRadius(
      const Rect.fromLTRB(-18, 48, 22, 74),
      const Radius.circular(10),
    );
    canvas.drawRRect(shoeRect, Paint()..color = shoe);
    canvas.drawRRect(shoeRect, stroke);
    canvas.restore();
  }

  void _drawArm(Canvas canvas, double elbowAngle, Paint stroke, bool isRight) {
    // Upper arm sleeve
    final upper = RRect.fromRectAndRadius(
      const Rect.fromLTRB(-16, 0, 16, 58),
      const Radius.circular(14),
    );
    canvas.drawRRect(upper, Paint()..color = hoodie);
    canvas.drawRRect(upper, stroke);

    // Forearm
    canvas.save();
    canvas.translate(0, 54);
    canvas.rotate(elbowAngle);

    final fore = RRect.fromRectAndRadius(
      const Rect.fromLTRB(-14, 0, 14, 50),
      const Radius.circular(13),
    );
    canvas.drawRRect(fore, Paint()..color = hoodieDark);
    canvas.drawRRect(fore, stroke);

    // Hand
    canvas.translate(0, 52);
    if (isRight) {
      canvas.rotate(pose.rightWrist);
      canvas.translate(pose.handTraceX, pose.handTraceY);
    }
    final hand = RRect.fromRectAndRadius(
      const Rect.fromLTRB(-13, 0, 13, 24),
      const Radius.circular(10),
    );
    canvas.drawRRect(hand, Paint()..color = skinLight);
    canvas.drawRRect(hand, stroke);

    canvas.restore();
  }

  void _drawHead(Canvas canvas, Paint stroke) {
    // Ears
    canvas.drawCircle(const Offset(-52, 2), 12, Paint()..color = skin);
    canvas.drawCircle(const Offset(-52, 2), 12, stroke);
    canvas.drawCircle(const Offset(52, 2), 12, Paint()..color = skin);
    canvas.drawCircle(const Offset(52, 2), 12, stroke);

    // Face
    final face = RRect.fromRectAndRadius(
      const Rect.fromLTRB(-46, -48, 46, 48),
      const Radius.circular(34),
    );
    canvas.drawRRect(face, Paint()..color = skin);
    canvas.drawRRect(face, stroke);

    // Curly hair
    final hairPaint = Paint()..color = hair;
    canvas.drawArc(
      const Rect.fromLTRB(-52, -62, 52, 10),
      math.pi,
      math.pi,
      true,
      hairPaint,
    );
    canvas.drawCircle(const Offset(-36, -36), 20, hairPaint);
    canvas.drawCircle(const Offset(-12, -50), 22, hairPaint);
    canvas.drawCircle(const Offset(16, -48), 22, hairPaint);
    canvas.drawCircle(const Offset(38, -34), 18, hairPaint);

    // Eyebrows
    final browY = -12 - (pose.browRaise * 6);
    final browPaint = Paint()
      ..color = hair
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(-28, browY), Offset(-10, browY - 2), browPaint);
    canvas.drawLine(Offset(10, browY - 2), Offset(28, browY), browPaint);

    // Eyes
    final eyeOpen = (1.0 - pose.blink.clamp(0.0, 0.9));
    final eyeH = 14.0 * eyeOpen;
    for (final dx in [-19.0, 19.0]) {
      if (eyeH > 2) {
        canvas.drawOval(
          Rect.fromCenter(center: Offset(dx, 4), width: 16, height: eyeH),
          Paint()..color = Colors.white,
        );
        canvas.drawOval(
          Rect.fromCenter(center: Offset(dx, 4), width: 16, height: eyeH),
          stroke,
        );
        canvas.drawCircle(
          Offset(dx, 4),
          4.5,
          Paint()..color = const Color(0xFF2A1E1A),
        );
      } else {
        canvas.drawLine(
          Offset(dx - 8, 4),
          Offset(dx + 8, 4),
          stroke,
        );
      }
    }

    // Nose
    canvas.drawLine(const Offset(0, 8), const Offset(-3, 20), stroke);

    // Mouth
    final smileHeight = 6 + (pose.smile * 14);
    final mouthRect = Rect.fromCenter(
      center: Offset(0, 30 + pose.smile * 2),
      width: 22 + pose.smile * 10,
      height: smileHeight,
    );
    canvas.drawArc(mouthRect, 0.15, math.pi - 0.3, false, stroke);
  }

  @override
  bool shouldRepaint(covariant CartoonAvatarPainter oldDelegate) =>
      oldDelegate.pose != pose;
}
