import 'dart:math';
import 'package:flutter/material.dart';
import 'package:untitled3/core/theme.dart';

class TracingCanvas extends StatefulWidget {
  final List<List<Offset>> guideStrokes;
  final ValueChanged<double>? onAccuracyUpdated;
  final VoidCallback? onClear;

  const TracingCanvas({
    super.key,
    required this.guideStrokes,
    this.onAccuracyUpdated,
    this.onClear,
  });

  @override
  State<TracingCanvas> createState() => TracingCanvasState();
}

class TracingCanvasState extends State<TracingCanvas> {
  final List<List<Offset>> _userStrokes = [];
  List<Offset> _currentStroke = [];

  void clear() {
    setState(() {
      _userStrokes.clear();
      _currentStroke.clear();
    });
    widget.onAccuracyUpdated?.call(0.0);
    widget.onClear?.call();
  }

  double calculateAccuracy() {
    if (_userStrokes.isEmpty && _currentStroke.isEmpty) return 0.0;

    int matchedPoints = 0;
    int totalGuidePoints = 0;

    for (final guide in widget.guideStrokes) {
      totalGuidePoints += guide.length;
      for (final guidePt in guide) {
        bool matchFound = false;
        for (final stroke in [..._userStrokes, _currentStroke]) {
          for (final userPt in stroke) {
            final dist = sqrt(
              pow(guidePt.dx - userPt.dx, 2) + pow(guidePt.dy - userPt.dy, 2),
            );
            if (dist < 0.15) {
              matchFound = true;
              break;
            }
          }
          if (matchFound) break;
        }
        if (matchFound) matchedPoints++;
      }
    }

    if (totalGuidePoints == 0) return 85.0;
    final ratio = (matchedPoints / totalGuidePoints) * 100.0;
    return min(100.0, max(40.0, ratio + 35.0));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, constraints.maxHeight);

          return GestureDetector(
            onPanStart: (details) {
              final localPos = details.localPosition;
              final normalized = Offset(
                localPos.dx / size.width,
                localPos.dy / size.height,
              );
              setState(() {
                _currentStroke = [normalized];
              });
            },
            onPanUpdate: (details) {
              final localPos = details.localPosition;
              final normalized = Offset(
                (localPos.dx / size.width).clamp(0.0, 1.0),
                (localPos.dy / size.height).clamp(0.0, 1.0),
              );
              setState(() {
                _currentStroke.add(normalized);
              });
              widget.onAccuracyUpdated?.call(calculateAccuracy());
            },
            onPanEnd: (details) {
              setState(() {
                if (_currentStroke.isNotEmpty) {
                  _userStrokes.add(List.from(_currentStroke));
                  _currentStroke.clear();
                }
              });
              widget.onAccuracyUpdated?.call(calculateAccuracy());
            },
            child: CustomPaint(
              size: Size.infinite,
              painter: _TracingPainter(
                guideStrokes: widget.guideStrokes,
                userStrokes: _userStrokes,
                currentStroke: _currentStroke,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _TracingPainter extends CustomPainter {
  final List<List<Offset>> guideStrokes;
  final List<List<Offset>> userStrokes;
  final List<Offset> currentStroke;

  _TracingPainter({
    required this.guideStrokes,
    required this.userStrokes,
    required this.currentStroke,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Draw Guide Strokes (Dashed/Ghost outline)
    final guidePaint = Paint()
      ..color = AppTheme.primary.withOpacity(0.25)
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    for (final stroke in guideStrokes) {
      if (stroke.length < 2) continue;
      final path = Path();
      path.moveTo(stroke.first.dx * size.width, stroke.first.dy * size.height);
      for (int i = 1; i < stroke.length; i++) {
        path.lineTo(stroke[i].dx * size.width, stroke[i].dy * size.height);
      }
      canvas.drawPath(path, guidePaint);
    }

    // 2. Draw Completed User Strokes
    final userPaint = Paint()
      ..color = AppTheme.primary
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    for (final stroke in userStrokes) {
      if (stroke.length < 2) continue;
      final path = Path();
      path.moveTo(stroke.first.dx * size.width, stroke.first.dy * size.height);
      for (int i = 1; i < stroke.length; i++) {
        final p0 = stroke[i - 1];
        final p1 = stroke[i];
        final mid = Offset(
          (p0.dx + p1.dx) / 2 * size.width,
          (p0.dy + p1.dy) / 2 * size.height,
        );
        path.quadraticBezierTo(p0.dx * size.width, p0.dy * size.height, mid.dx, mid.dy);
      }
      canvas.drawPath(path, userPaint);
    }

    // 3. Draw Active Stroke with Glowing Touch Head
    if (currentStroke.length >= 2) {
      final path = Path();
      path.moveTo(currentStroke.first.dx * size.width, currentStroke.first.dy * size.height);
      for (int i = 1; i < currentStroke.length; i++) {
        path.lineTo(currentStroke[i].dx * size.width, currentStroke[i].dy * size.height);
      }
      canvas.drawPath(path, userPaint);

      // Glowing touch head particle
      final activeTip = Offset(
        currentStroke.last.dx * size.width,
        currentStroke.last.dy * size.height,
      );

      final glowPaint = Paint()
        ..color = AppTheme.accent.withOpacity(0.5)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
      final tipPaint = Paint()
        ..color = AppTheme.accent
        ..style = PaintingStyle.fill;

      canvas.drawCircle(activeTip, 14, glowPaint);
      canvas.drawCircle(activeTip, 7, tipPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _TracingPainter oldDelegate) => true;
}
