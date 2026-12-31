import 'package:flutter/material.dart';
import 'package:untitled3/core/theme.dart';

class AnimatedStrokeDemo extends StatefulWidget {
  final List<List<Offset>> guideStrokes;
  final String letter;
  final double height;
  final double width;

  const AnimatedStrokeDemo({
    super.key,
    required this.guideStrokes,
    required this.letter,
    this.height = 220,
    this.width = double.infinity,
  });

  @override
  State<AnimatedStrokeDemo> createState() => _AnimatedStrokeDemoState();
}

class _AnimatedStrokeDemoState extends State<AnimatedStrokeDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _animation;
  bool _isPlaying = true;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );

    _animation = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeInOut,
    )..addListener(() {
        setState(() {});
      });

    _animController.repeat(reverse: false);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      if (_isPlaying) {
        _animController.stop();
        _isPlaying = false;
      } else {
        _animController.repeat(reverse: false);
        _isPlaying = true;
      }
    });
  }

  void _replay() {
    _animController.reset();
    _animController.repeat(reverse: false);
    setState(() => _isPlaying = true);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      width: widget.width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.primary.withOpacity(0.3), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Stroke Drawing Painter
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: CustomPaint(
                painter: _StrokeDemoPainter(
                  guideStrokes: widget.guideStrokes,
                  progress: _animation.value,
                ),
              ),
            ),
          ),

          // Header Overlay
          Positioned(
            top: 12,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.gesture, color: AppTheme.primary, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        'Stroke Order Demo: ${widget.letter}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        _isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill,
                        color: AppTheme.primary,
                        size: 22,
                      ),
                      onPressed: _togglePlayPause,
                    ),
                    IconButton(
                      icon: const Icon(Icons.replay, color: AppTheme.textSecondary, size: 20),
                      onPressed: _replay,
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Bottom Progress Indicator Line
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(18)),
              child: LinearProgressIndicator(
                value: _animation.value,
                backgroundColor: Colors.grey.shade200,
                valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primary),
                minHeight: 4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StrokeDemoPainter extends CustomPainter {
  final List<List<Offset>> guideStrokes;
  final double progress;

  _StrokeDemoPainter({
    required this.guideStrokes,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (guideStrokes.isEmpty) return;

    // 1. Draw static faint background guide
    final bgPaint = Paint()
      ..color = AppTheme.primary.withOpacity(0.15)
      ..strokeWidth = 10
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
      canvas.drawPath(path, bgPaint);
    }

    // 2. Compute overall path length across all strokes
    double totalLength = 0.0;
    final List<Path> strokePaths = [];

    for (final stroke in guideStrokes) {
      if (stroke.length < 2) continue;
      final path = Path();
      path.moveTo(stroke.first.dx * size.width, stroke.first.dy * size.height);
      for (int i = 1; i < stroke.length; i++) {
        path.lineTo(stroke[i].dx * size.width, stroke[i].dy * size.height);
      }
      strokePaths.add(path);
      for (final metric in path.computeMetrics()) {
        totalLength += metric.length;
      }
    }

    final targetLength = totalLength * progress;
    double currentLength = 0.0;
    Offset? penTipPosition;

    final animPaint = Paint()
      ..color = AppTheme.primary
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    // 3. Draw animated path up to targetLength
    for (final path in strokePaths) {
      for (final metric in path.computeMetrics()) {
        if (currentLength + metric.length <= targetLength) {
          canvas.drawPath(metric.extractPath(0, metric.length), animPaint);
          currentLength += metric.length;
          penTipPosition = metric.getTangentForOffset(metric.length)?.position;
        } else if (currentLength < targetLength) {
          final remaining = targetLength - currentLength;
          final extracted = metric.extractPath(0, remaining);
          canvas.drawPath(extracted, animPaint);
          penTipPosition = metric.getTangentForOffset(remaining)?.position;
          currentLength += remaining;
          break;
        }
      }
      if (currentLength >= targetLength) break;
    }

    // 4. Draw glowing pen tip head indicator
    if (penTipPosition != null) {
      final glowPaint = Paint()
        ..color = AppTheme.accent.withOpacity(0.4)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
      final tipPaint = Paint()
        ..color = AppTheme.accent
        ..style = PaintingStyle.fill;

      canvas.drawCircle(penTipPosition, 10, glowPaint);
      canvas.drawCircle(penTipPosition, 6, tipPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _StrokeDemoPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
