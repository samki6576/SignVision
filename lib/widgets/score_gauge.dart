import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:untitled3/config/app_theme.dart';

class ScoreGauge extends StatelessWidget {
  final double score; // 0 to 100
  final String label;
  final String subLabel;
  final Color color;
  final double size;

  const ScoreGauge({
    super.key,
    required this.score,
    required this.label,
    this.subLabel = '',
    this.color = SignVisionTheme.emerald,
    this.size = 130,
  });

  @override
  Widget build(BuildContext context) {
    final clampedScore = score.clamp(0.0, 100.0);

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _ScoreGaugePainter(
              percent: clampedScore / 100.0,
              color: color,
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${clampedScore.toInt()}',
                style: TextStyle(
                  fontSize: size * 0.28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                label,
                style: TextStyle(
                  fontSize: size * 0.11,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              if (subLabel.isNotEmpty)
                Text(
                  subLabel,
                  style: const TextStyle(
                    fontSize: 10,
                    color: SignVisionTheme.textSecondary,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ScoreGaugePainter extends CustomPainter {
  final double percent;
  final Color color;

  _ScoreGaugePainter({required this.percent, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 16) / 2;

    final bgPaint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke;

    final valPaint = Paint()
      ..color = color
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi * 0.75,
      math.pi * 1.5,
      false,
      bgPaint,
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi * 0.75,
      math.pi * 1.5 * percent,
      false,
      valPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ScoreGaugePainter oldDelegate) =>
      oldDelegate.percent != percent || oldDelegate.color != color;
}
