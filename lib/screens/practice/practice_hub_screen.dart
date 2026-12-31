import 'package:flutter/material.dart';
import 'package:untitled3/core/theme.dart';
import 'package:untitled3/core/routes.dart';

class PracticeHubScreen extends StatelessWidget {
  const PracticeHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Practice Hub')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Practice Mode ⚡',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Train your muscle memory with different interactive modes.',
              style: TextStyle(color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 24),
            _buildModeCard(
              context,
              title: 'Gesture Tracing Canvas',
              desc:
                  'Draw gesture strokes over ghost templates with instant scoring.',
              icon: Icons.draw,
              color: AppTheme.primary,
              route: AppRoutes.tracingPractice,
            ),
            const SizedBox(height: 16),
            _buildModeCard(
              context,
              title: 'Camera Hand Feedback',
              desc:
                  'On-device hand landmarks, skeleton overlay, and fingertip guide feedback.',
              icon: Icons.camera_front,
              color: const Color(0xFF3B82F6),
              route: AppRoutes.tracingPractice,
            ),
            const SizedBox(height: 16),
            _buildModeCard(
              context,
              title: 'Simon Signs',
              desc: 'Practice letter recall with an offline sequence game.',
              icon: Icons.bolt,
              color: AppTheme.accent,
              route: AppRoutes.gestureGame,
            ),
            const SizedBox(height: 16),
            _buildModeCard(context,
                title: 'Sign-off Studio',
                desc:
                    'Record and replay short practice videos stored on this device.',
                icon: Icons.video_camera_front,
                color: const Color(0xFF8B5CF6),
                route: AppRoutes.signOff),
            const SizedBox(height: 16),
            _buildModeCard(context,
                title: 'Deaf Culture Lessons',
                desc:
                    'Learn respectful communication and community context with short quizzes.',
                icon: Icons.diversity_3,
                color: const Color(0xFF0EA5E9),
                route: AppRoutes.culture),
          ],
        ),
      ),
    );
  }

  Widget _buildModeCard(
    BuildContext context, {
    required String title,
    required String desc,
    required IconData icon,
    required Color color,
    required String route,
  }) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: color, size: 32),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    desc,
                    style: const TextStyle(
                        color: AppTheme.textSecondary, fontSize: 13),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios,
                size: 16, color: AppTheme.textSecondary),
          ],
        ),
      ),
    );
  }
}
