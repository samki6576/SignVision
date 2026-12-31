import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:hand_landmarker/hand_landmarker.dart';
import 'package:untitled3/core/theme.dart';

class Asl3DHandVisualizer extends StatefulWidget {
  final String letter;
  final List<Hand>? liveHands;
  final double height;
  final double width;

  const Asl3DHandVisualizer({
    super.key,
    required this.letter,
    this.liveHands,
    this.height = 240,
    this.width = double.infinity,
  });

  @override
  State<Asl3DHandVisualizer> createState() => _Asl3DHandVisualizerState();
}

class _Asl3DHandVisualizerState extends State<Asl3DHandVisualizer>
    with SingleTickerProviderStateMixin {
  double _rotX = 0.2;
  double _rotY = -0.3;

  late AnimationController _animController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _animation = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeInOutCubic,
    )..addListener(() {
        setState(() {});
      });

    _animController.forward();
  }

  @override
  void didUpdateWidget(covariant Asl3DHandVisualizer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.letter != widget.letter) {
      _animController.reset();
      _animController.forward();
    }
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _replayAnimation() {
    _animController.reset();
    _animController.forward();
  }

  @override
  Widget build(BuildContext context) {
    final posePoints = _get3DPoseForLetter(widget.letter, widget.liveHands);

    return Container(
      height: widget.height,
      width: widget.width,
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A), // Dark Slate 3D Viewport
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.primary.withOpacity(0.4), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Ambient Background Radial Glow
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: RadialGradient(
                  colors: [
                    AppTheme.primary.withOpacity(0.18),
                    Colors.transparent,
                  ],
                  radius: 0.8,
                ),
              ),
            ),
          ),

          // Interactive 3D Orbit Gesture Detector
          GestureDetector(
            onPanUpdate: (details) {
              setState(() {
                _rotY += details.delta.dx * 0.01;
                _rotX -= details.delta.dy * 0.01;
                _rotX = _rotX.clamp(-math.pi / 3, math.pi / 3);
              });
            },
            child: CustomPaint(
              size: Size.infinite,
              painter: _Hand3DPainter(
                points: posePoints,
                rotX: _rotX,
                rotY: _rotY,
                isLive: widget.liveHands != null && widget.liveHands!.isNotEmpty,
              ),
            ),
          ),

          // Top Header Controls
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
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        widget.liveHands != null && widget.liveHands!.isNotEmpty
                            ? Icons.sensors
                            : Icons.rotate_90_degrees_ccw,
                        color: widget.liveHands != null && widget.liveHands!.isNotEmpty
                            ? Colors.greenAccent
                            : AppTheme.accent,
                        size: 16,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        widget.liveHands != null && widget.liveHands!.isNotEmpty
                            ? 'Camera Synced'
                            : '3D ASL Model: ${widget.letter}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                Row(
                  children: [
                    if (widget.liveHands == null || widget.liveHands!.isEmpty)
                      IconButton(
                        icon: Icon(
                          _animController.isAnimating ? Icons.motion_photos_on : Icons.play_circle_fill,
                          color: AppTheme.accent,
                          size: 24,
                        ),
                        tooltip: 'Play ASL Sign Animation',
                        onPressed: _replayAnimation,
                      ),
                    IconButton(
                      icon: const Icon(Icons.restart_alt, color: Colors.white70, size: 20),
                      onPressed: () {
                        setState(() {
                          _rotX = 0.2;
                          _rotY = -0.3;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Bottom Hint
          const Positioned(
            bottom: 10,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'Drag to rotate 3D hand 360° • Tap play for real ASL animation',
                style: TextStyle(color: Colors.white38, fontSize: 11),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<_Point3D> _get3DPoseForLetter(String letter, List<Hand>? liveHands) {
    if (liveHands != null && liveHands.isNotEmpty && liveHands.first.landmarks.length >= 21) {
      final landmarks = liveHands.first.landmarks;
      return landmarks.map((lm) => _Point3D((lm.x - 0.5) * 2, (lm.y - 0.5) * 2, lm.z * 2)).toList();
    }

    final openPose = _openHandPose();
    final targetPose = _targetPoseForLetter(letter);

    final t = _animation.value;
    return List.generate(21, (i) {
      final p1 = openPose[i];
      final p2 = targetPose[i];
      return _Point3D(
        p1.x + (p2.x - p1.x) * t,
        p1.y + (p2.y - p1.y) * t,
        p1.z + (p2.z - p1.z) * t,
      );
    });
  }

  List<_Point3D> _openHandPose() {
    return _basePose(
      thumbCurl: 1.0,
      indexExt: 1.0,
      middleExt: 1.0,
      ringExt: 1.0,
      pinkyExt: 1.0,
      spread: 0.15,
    );
  }

  List<_Point3D> _targetPoseForLetter(String letter) {
    final String char = letter.toUpperCase();
    if (char == 'B') {
      return _basePose(
        thumbCurl: 0.8,
        indexExt: 1.0,
        middleExt: 1.0,
        ringExt: 1.0,
        pinkyExt: 1.0,
      );
    } else if (char == 'C') {
      return _basePose(
        thumbCurl: 0.4,
        indexExt: 0.5,
        middleExt: 0.5,
        ringExt: 0.5,
        pinkyExt: 0.5,
        spread: 0.3,
      );
    } else if (char == 'D') {
      return _basePose(
        thumbCurl: 0.6,
        indexExt: 1.0,
        middleExt: 0.2,
        ringExt: 0.2,
        pinkyExt: 0.2,
      );
    } else if (char == 'E') {
      return _basePose(
        thumbCurl: 0.9,
        indexExt: 0.1,
        middleExt: 0.1,
        ringExt: 0.1,
        pinkyExt: 0.1,
      );
    }

    // Default Pose for 'A' (Fist with thumb pressed against index)
    return _basePose(
      thumbCurl: 0.1,
      indexExt: 0.15,
      middleExt: 0.15,
      ringExt: 0.15,
      pinkyExt: 0.15,
    );
  }

  List<_Point3D> _basePose({
    double thumbCurl = 0.2,
    double indexExt = 1.0,
    double middleExt = 1.0,
    double ringExt = 1.0,
    double pinkyExt = 1.0,
    double spread = 0.1,
  }) {
    final List<_Point3D> p = List.filled(21, const _Point3D(0, 0, 0));
    // 0: Wrist
    p[0] = const _Point3D(0.0, 0.6, 0.0);

    // Thumb (1-4)
    p[1] = const _Point3D(-0.15, 0.4, -0.05);
    p[2] = const _Point3D(-0.3, 0.2, -0.1);
    p[3] = _Point3D(-0.35 + (1 - thumbCurl) * 0.1, 0.0, -0.15);
    p[4] = _Point3D(-0.3 - thumbCurl * 0.15, -0.1 + thumbCurl * 0.1, -0.1);

    // Index (5-8)
    p[5] = const _Point3D(-0.2, 0.1, -0.05);
    p[6] = _Point3D(-0.22, 0.1 - indexExt * 0.25, -0.05 - (1 - indexExt) * 0.2);
    p[7] = _Point3D(-0.23, 0.1 - indexExt * 0.45, -0.05 - (1 - indexExt) * 0.3);
    p[8] = _Point3D(-0.24, 0.1 - indexExt * 0.65, -0.05 - (1 - indexExt) * 0.35);

    // Middle (9-12)
    p[9] = const _Point3D(-0.05, 0.05, -0.05);
    p[10] = _Point3D(-0.05, 0.05 - middleExt * 0.27, -0.05 - (1 - middleExt) * 0.2);
    p[11] = _Point3D(-0.05, 0.05 - middleExt * 0.48, -0.05 - (1 - middleExt) * 0.3);
    p[12] = _Point3D(-0.05, 0.05 - middleExt * 0.7, -0.05 - (1 - middleExt) * 0.35);

    // Ring (13-16)
    p[13] = const _Point3D(0.1, 0.1, -0.05);
    p[14] = _Point3D(0.1 + spread, 0.1 - ringExt * 0.25, -0.05 - (1 - ringExt) * 0.2);
    p[15] = _Point3D(0.12 + spread, 0.1 - ringExt * 0.45, -0.05 - (1 - ringExt) * 0.3);
    p[16] = _Point3D(0.14 + spread, 0.1 - ringExt * 0.65, -0.05 - (1 - ringExt) * 0.35);

    // Pinky (17-20)
    p[17] = const _Point3D(0.25, 0.2, -0.05);
    p[18] = _Point3D(0.28 + spread, 0.2 - pinkyExt * 0.2, -0.05 - (1 - pinkyExt) * 0.2);
    p[19] = _Point3D(0.31 + spread, 0.2 - pinkyExt * 0.38, -0.05 - (1 - pinkyExt) * 0.3);
    p[20] = _Point3D(0.34 + spread, 0.2 - pinkyExt * 0.55, -0.05 - (1 - pinkyExt) * 0.35);

    return p;
  }
}

class _Point3D {
  final double x;
  final double y;
  final double z;
  const _Point3D(this.x, this.y, this.z);
}

class _Hand3DPainter extends CustomPainter {
  final List<_Point3D> points;
  final double rotX;
  final double rotY;
  final bool isLive;

  _Hand3DPainter({
    required this.points,
    required this.rotX,
    required this.rotY,
    required this.isLive,
  });

  static const _bones = <List<int>>[
    [0, 1], [1, 2], [2, 3], [3, 4], // Thumb
    [0, 5], [5, 6], [6, 7], [7, 8], // Index
    [0, 9], [9, 10], [10, 11], [11, 12], // Middle
    [0, 13], [13, 14], [14, 15], [15, 16], // Ring
    [0, 17], [17, 18], [18, 19], [19, 20], // Pinky
    [5, 9], [9, 13], [13, 17], // Palm bridge
  ];

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 21) return;

    final center = Offset(size.width / 2, size.height / 2 + 10);
    final scale = math.min(size.width, size.height) * 0.45;

    // Transform 3D points based on rotX and rotY
    final projected = points.map((p) {
      final cosY = math.cos(rotY);
      final sinY = math.sin(rotY);
      final x1 = p.x * cosY + p.z * sinY;
      final z1 = -p.x * sinY + p.z * cosY;

      final cosX = math.cos(rotX);
      final sinX = math.sin(rotX);
      final y2 = p.y * cosX - z1 * sinX;
      final z2 = p.y * sinX + z1 * cosX;

      const distance = 3.0;
      final fov = distance / (distance + z2);

      final screenX = center.dx + x1 * scale * fov;
      final screenY = center.dy + y2 * scale * fov;
      return MapEntry(Offset(screenX, screenY), z2);
    }).toList();

    // 1. Draw Palm Mesh Fill Shading
    final palmPath = Path()
      ..moveTo(projected[0].key.dx, projected[0].key.dy)
      ..lineTo(projected[5].key.dx, projected[5].key.dy)
      ..lineTo(projected[9].key.dx, projected[9].key.dy)
      ..lineTo(projected[13].key.dx, projected[13].key.dy)
      ..lineTo(projected[17].key.dx, projected[17].key.dy)
      ..close();

    final palmPaint = Paint()
      ..color = (isLive ? Colors.greenAccent : AppTheme.primary).withOpacity(0.12)
      ..style = PaintingStyle.fill;
    canvas.drawPath(palmPath, palmPaint);

    // 2. Draw 3D Bones with depth shading
    for (final b in _bones) {
      final p1 = projected[b[0]].key;
      final p2 = projected[b[1]].key;
      final avgZ = (projected[b[0]].value + projected[b[1]].value) / 2;

      final alpha = ((1.0 - avgZ * 0.3)).clamp(0.4, 1.0);
      final bonePaint = Paint()
        ..color = (isLive ? Colors.greenAccent : AppTheme.primary).withOpacity(alpha)
        ..strokeWidth = math.max(2.5, 6.0 * alpha)
        ..strokeCap = StrokeCap.round;

      canvas.drawLine(p1, p2, bonePaint);
    }

    // 3. Draw 3D Joint Node Caps
    for (int i = 0; i < projected.length; i++) {
      final pt = projected[i].key;
      final z = projected[i].value;
      final alpha = ((1.0 - z * 0.3)).clamp(0.5, 1.0);

      final isFingertip = [4, 8, 12, 16, 20].contains(i);
      final jointPaint = Paint()
        ..color = isFingertip
            ? AppTheme.accent
            : (isLive ? Colors.cyanAccent : Colors.white).withOpacity(alpha)
        ..style = PaintingStyle.fill;

      canvas.drawCircle(pt, isFingertip ? 6.5 : 4.5, jointPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _Hand3DPainter oldDelegate) => true;
}
