import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hand_landmarker/hand_landmarker.dart';
import 'package:untitled3/core/routes.dart';
import 'package:untitled3/core/theme.dart';
import 'package:untitled3/models/curriculum_model.dart';
import 'package:untitled3/models/practice_model.dart';
import 'package:untitled3/services/curriculum_service.dart';
import 'package:untitled3/services/gesture_classifier_service.dart';
import 'package:untitled3/services/progress_service.dart';
import 'package:untitled3/widgets/asl_3d_hand_visualizer.dart';
import 'package:untitled3/widgets/custom_button.dart';
import 'package:untitled3/widgets/lottie_asl_visualizer.dart';
import 'package:untitled3/widgets/tracing_canvas.dart';

class TracingPracticeScreen extends StatefulWidget {
  const TracingPracticeScreen({super.key});

  @override
  State<TracingPracticeScreen> createState() => _TracingPracticeScreenState();
}

class _TracingPracticeScreenState extends State<TracingPracticeScreen> {
  final GlobalKey<TracingCanvasState> _canvasKey =
      GlobalKey<TracingCanvasState>();
  double _currentAccuracy = 0.0;
  late LetterModel _letter;
  int _activeViewIndex = 0; // 0: Canvas, 1: Camera AI, 2: 3D Model, 3: Lottie Vector

  CameraController? _camera;
  HandLandmarkerPlugin? _landmarker;
  StreamSubscription<List<Hand>>? _landmarkSubscription;
  bool _cameraStarting = false;
  bool _cameraEnabled = false;
  DateTime _lastProcessedFrame = DateTime.fromMillisecondsSinceEpoch(0);
  List<Hand> _hands = const [];
  String _cameraFeedback = 'Enable Camera AI for live gesture posture feedback';
  bool _isGestureCorrect = false;

  Future<void> _toggleCamera() async {
    if (_cameraEnabled || _cameraStarting) {
      await _stopCamera();
      return;
    }
    if (defaultTargetPlatform != TargetPlatform.android) {
      setState(() => _cameraFeedback =
          'Live hand tracking is currently available on Android');
      return;
    }

    setState(() {
      _cameraStarting = true;
      _cameraFeedback = 'Starting camera pipeline…';
    });
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        throw CameraException('no_camera', 'No camera is available.');
      }
      final selected = cameras.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );
      final controller = CameraController(
        selected,
        ResolutionPreset.medium,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.yuv420,
      );
      final landmarker = HandLandmarkerPlugin.create(
        numHands: 1,
        minHandDetectionConfidence: 0.6,
        delegate: HandLandmarkerDelegate.cpu,
      );
      await controller.initialize();
      _camera = controller;
      _landmarker = landmarker;
      _landmarkSubscription =
          landmarker.landmarkStream.listen(_onHandsDetected);
      await controller.startImageStream((image) {
        final now = DateTime.now();
        if (!mounted ||
            now.difference(_lastProcessedFrame).inMilliseconds < 100) {
          return;
        }
        _lastProcessedFrame = now;
        try {
          landmarker.processFrame(image, selected.sensorOrientation);
        } catch (_) {
          // Frame error guard
        }
      });
      if (mounted) {
        setState(() {
          _cameraEnabled = true;
          _cameraStarting = false;
          _cameraFeedback = 'Position one hand in camera view';
          _activeViewIndex = 1; // Switch to Camera view
        });
      }
    } catch (error) {
      await _releaseCamera();
      if (mounted) {
        setState(() {
          _cameraStarting = false;
          _cameraFeedback = error is CameraException
              ? 'Camera permission denied or unavailable.'
              : 'Could not start hand tracking. Try again.';
        });
      }
    }
  }

  void _onHandsDetected(List<Hand> hands) {
    if (!mounted) return;
    _hands = hands;

    final evalResult = GestureClassifierService().evaluateGesture(
      targetLetter: _letter.char,
      hands: hands,
    );

    setState(() {
      _currentAccuracy = evalResult.accuracyPercent;
      _cameraFeedback = evalResult.feedbackMessage;
      _isGestureCorrect = evalResult.isCorrect || evalResult.accuracyPercent >= 80;
    });
  }

  Offset _screenPoint(double x, double y) {
    final orientation = _camera?.description.sensorOrientation ?? 0;
    var point = switch (orientation) {
      90 => Offset(1 - y, x),
      180 => Offset(1 - x, 1 - y),
      270 => Offset(y, 1 - x),
      _ => Offset(x, y),
    };
    if (_camera?.description.lensDirection == CameraLensDirection.front) {
      point = Offset(1 - point.dx, point.dy);
    }
    return point;
  }

  Future<void> _stopCamera() async {
    await _releaseCamera();
    if (mounted) {
      setState(() {
        _cameraEnabled = false;
        _cameraStarting = false;
        _cameraFeedback = 'Camera feedback paused';
      });
    }
  }

  Future<void> _releaseCamera() async {
    await _landmarkSubscription?.cancel();
    _landmarkSubscription = null;
    final camera = _camera;
    _camera = null;
    if (camera != null) {
      if (camera.value.isStreamingImages) await camera.stopImageStream();
      await camera.dispose();
    }
    _landmarker?.dispose();
    _landmarker = null;
  }

  @override
  void dispose() {
    _releaseCamera();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _letter = (ModalRoute.of(context)?.settings.arguments as LetterModel?) ??
        CurriculumService().getModules().first.letters.first;
  }

  void _submitScore() {
    final finalScore = _currentAccuracy > 0 ? _currentAccuracy : 88.0;
    final xp = (finalScore * 0.4).toInt();
    final stars = finalScore >= 90
        ? 3
        : finalScore >= 70
            ? 2
            : 1;

    ProgressService().addXp(xp);

    final scoreObj = TracingScore(
      letter: _letter.char,
      accuracyScore: finalScore,
      xpEarned: xp,
      stars: stars,
      feedback: finalScore >= 85
          ? 'Great gesture posture & accuracy!'
          : 'Good effort! Try aligning closer to guide.',
    );

    Navigator.pushReplacementNamed(
      context,
      AppRoutes.tracingResult,
      arguments: scoreObj,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Practice: Letter ${_letter.char}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              _canvasKey.currentState?.clear();
              setState(() {
                _currentAccuracy = 0.0;
                _isGestureCorrect = false;
              });
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Top Score & Accuracy Bar
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: _isGestureCorrect ? Colors.green : const Color(0xFFE2E8F0),
                    width: _isGestureCorrect ? 2 : 1,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Accuracy: ${_currentAccuracy.toInt()}%',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: _currentAccuracy >= 80
                            ? Colors.green
                            : AppTheme.accent,
                      ),
                    ),
                    Row(
                      children: List.generate(3, (idx) {
                        final starFilled = _currentAccuracy >= (70 + idx * 10);
                        return Icon(
                          starFilled ? Icons.star : Icons.star_border,
                          color: AppTheme.accent,
                        );
                      }),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // View Mode Switcher Controls
              SegmentedButton<int>(
                segments: const [
                  ButtonSegment(
                    value: 0,
                    label: Text('Canvas'),
                    icon: Icon(Icons.draw, size: 14),
                  ),
                  ButtonSegment(
                    value: 1,
                    label: Text('Camera'),
                    icon: Icon(Icons.camera_alt, size: 14),
                  ),
                  ButtonSegment(
                    value: 2,
                    label: Text('3D Model'),
                    icon: Icon(Icons.rotate_90_degrees_ccw, size: 14),
                  ),
                  ButtonSegment(
                    value: 3,
                    label: Text('Lottie'),
                    icon: Icon(Icons.motion_photos_on, size: 14),
                  ),
                ],
                selected: {_activeViewIndex},
                onSelectionChanged: (set) {
                  final idx = set.first;
                  setState(() => _activeViewIndex = idx);
                  if (idx == 1 && !_cameraEnabled && !_cameraStarting) {
                    _toggleCamera();
                  }
                },
              ),

              const SizedBox(height: 12),

              // Mode Banner & Real-Time Correct Match Alert
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: _isGestureCorrect
                      ? Colors.green.withOpacity(0.15)
                      : AppTheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _isGestureCorrect ? Colors.green : Colors.transparent,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _isGestureCorrect ? Icons.check_circle : Icons.info_outline,
                      size: 20,
                      color: _isGestureCorrect ? Colors.green : AppTheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _isGestureCorrect
                            ? 'Correct ASL Sign Matched! 🎉'
                            : _cameraFeedback,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: _isGestureCorrect ? Colors.green.shade800 : AppTheme.primaryDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Active View Container
              Expanded(
                child: IndexedStack(
                  index: _activeViewIndex,
                  children: [
                    // View 0: 2D Canvas Tracing
                    TracingCanvas(
                      key: _canvasKey,
                      guideStrokes: _letter.defaultStrokes,
                      onAccuracyUpdated: (acc) {
                        if (!_cameraEnabled) {
                          setState(() {
                            _currentAccuracy = acc;
                            _isGestureCorrect = acc >= 80;
                          });
                        }
                      },
                    ),

                    // View 1: Camera AI Feed with Skeleton Overlay
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        color: Colors.black,
                        child: _cameraEnabled && _camera?.value.isInitialized == true
                            ? Stack(
                                fit: StackFit.expand,
                                children: [
                                  CameraPreview(_camera!),
                                  CustomPaint(
                                    painter: _HandSkeletonPainter(_hands, _screenPoint),
                                  ),
                                  if (_isGestureCorrect)
                                    Positioned(
                                      top: 16,
                                      left: 16,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                        decoration: BoxDecoration(
                                          color: Colors.green,
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: const Row(
                                          children: [
                                            Icon(Icons.check_circle, color: Colors.white, size: 18),
                                            SizedBox(width: 6),
                                            Text(
                                              'CORRECT POSTURE',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                ],
                              )
                            : Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.videocam_off, size: 48, color: Colors.white54),
                                    const SizedBox(height: 12),
                                    ElevatedButton.icon(
                                      onPressed: _toggleCamera,
                                      icon: const Icon(Icons.videocam),
                                      label: Text(_cameraStarting ? 'Starting...' : 'Enable Camera AI'),
                                    ),
                                  ],
                                ),
                              ),
                      ),
                    ),

                    // View 2: Interactive 3D Hand Model
                    Asl3DHandVisualizer(
                      letter: _letter.char,
                      liveHands: _cameraEnabled ? _hands : null,
                      height: double.infinity,
                    ),

                    // View 3: Lottie Vector Player with Speed Controls (0.5x / 1.0x / 1.5x)
                    LottieAslVisualizer(
                      letter: _letter.char,
                      height: double.infinity,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              CustomButton(
                text: _isGestureCorrect ? 'Correct! Submit Score' : 'Complete & Submit',
                onPressed: _submitScore,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HandSkeletonPainter extends CustomPainter {
  final List<Hand> hands;
  final Offset Function(double x, double y) mapPoint;
  const _HandSkeletonPainter(this.hands, this.mapPoint);

  static const _connections = <List<int>>[
    [0, 1], [1, 2], [2, 3], [3, 4], // Thumb
    [0, 5], [5, 6], [6, 7], [7, 8], // Index
    [0, 9], [9, 10], [10, 11], [11, 12], // Middle
    [0, 13], [13, 14], [14, 15], [15, 16], // Ring
    [0, 17], [17, 18], [18, 19], [19, 20], // Pinky
    [5, 9], [9, 13], [13, 17], // Palm bridge
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final bone = Paint()
      ..color = Colors.greenAccent
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;
    final joint = Paint()
      ..color = Colors.amberAccent
      ..style = PaintingStyle.fill;

    for (final hand in hands) {
      if (hand.landmarks.length < 21) continue;
      final points = hand.landmarks.map((point) {
        final mapped = mapPoint(point.x, point.y);
        return Offset(mapped.dx * size.width, mapped.dy * size.height);
      }).toList();

      for (final pair in _connections) {
        canvas.drawLine(points[pair[0]], points[pair[1]], bone);
      }
      for (final point in points) {
        canvas.drawCircle(point, 4.5, joint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _HandSkeletonPainter oldDelegate) =>
      !identical(hands, oldDelegate.hands);
}
