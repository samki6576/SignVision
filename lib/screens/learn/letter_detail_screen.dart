import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:untitled3/core/routes.dart';
import 'package:untitled3/core/theme.dart';
import 'package:untitled3/models/curriculum_model.dart';
import 'package:untitled3/services/curriculum_service.dart';
import 'package:untitled3/widgets/animated_stroke_demo.dart';
import 'package:untitled3/widgets/asl_3d_hand_visualizer.dart';
import 'package:untitled3/widgets/custom_button.dart';
import 'package:untitled3/widgets/lottie_asl_visualizer.dart';

class LetterDetailScreen extends StatefulWidget {
  const LetterDetailScreen({super.key});

  @override
  State<LetterDetailScreen> createState() => _LetterDetailScreenState();
}

class _LetterDetailScreenState extends State<LetterDetailScreen> {
  int _selectedVisualizerTab = 0; // 0: 3D Model, 1: Lottie Vector, 2: Stroke Demo

  @override
  Widget build(BuildContext context) {
    final letter = (ModalRoute.of(context)?.settings.arguments as LetterModel?) ??
        CurriculumService().getModules().first.letters.first;

    return Scaffold(
      appBar: AppBar(title: Text('Letter ${letter.char}')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Visualizer Selector Tabs
              SegmentedButton<int>(
                segments: const [
                  ButtonSegment(
                    value: 0,
                    label: Text('3D Model'),
                    icon: Icon(Icons.rotate_90_degrees_ccw, size: 16),
                  ),
                  ButtonSegment(
                    value: 1,
                    label: Text('Lottie Vector'),
                    icon: Icon(Icons.motion_photos_on, size: 16),
                  ),
                  ButtonSegment(
                    value: 2,
                    label: Text('Stroke Demo'),
                    icon: Icon(Icons.gesture, size: 16),
                  ),
                ],
                selected: {_selectedVisualizerTab},
                onSelectionChanged: (set) {
                  setState(() => _selectedVisualizerTab = set.first);
                },
              ).animate().fadeIn(duration: 400.ms),

              const SizedBox(height: 16),

              // Active Visualizer Container
              IndexedStack(
                index: _selectedVisualizerTab,
                children: [
                  // Tab 0: 3D Hand Model
                  Asl3DHandVisualizer(
                    letter: letter.char,
                    height: 220,
                  ),

                  // Tab 1: Lottie Vector Animation with Speed Controls
                  LottieAslVisualizer(
                    letter: letter.char,
                    height: 220,
                  ),

                  // Tab 2: Animated Stroke-by-Stroke Drawing Demo
                  AnimatedStrokeDemo(
                    guideStrokes: letter.defaultStrokes,
                    letter: letter.char,
                    height: 220,
                  ),
                ],
              ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0),

              const SizedBox(height: 20),

              Text(
                'ASL Gesture Guide (${letter.char})',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ).animate().fadeIn(delay: 200.ms, duration: 400.ms),
              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.lightbulb_outline, color: AppTheme.accent),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            letter.visualTip,
                            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Text(
                      letter.description,
                      style: const TextStyle(color: AppTheme.textSecondary, height: 1.4),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms, duration: 500.ms).slideY(begin: 0.1, end: 0),

              const SizedBox(height: 24),

              CustomButton(
                text: 'Start Interactive Practice',
                icon: Icons.draw,
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.tracingPractice,
                    arguments: letter,
                  );
                },
              ).animate().fadeIn(delay: 400.ms, duration: 400.ms),
            ],
          ),
        ),
      ),
    );
  }
}
