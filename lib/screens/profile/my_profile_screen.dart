import 'package:flutter/material.dart';
import 'package:untitled3/config/app_theme.dart';
import 'package:untitled3/core/routes.dart';
import 'package:untitled3/services/appwrite_service.dart';
import 'package:untitled3/services/storage_service.dart';
import 'package:untitled3/widgets/ambient_background.dart';
import 'package:untitled3/widgets/appwrite_status_pill.dart';
import 'package:untitled3/widgets/glass_card.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final storage = StorageService();
    final appwrite = AppwriteService();

    final pre = storage.getPreTestScore();
    final post = storage.getPostTestScore();
    final sus = storage.getLastSusScore();
    final learned = storage.getLearnedLettersCount();

    return AmbientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Student Profile & Performance'),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: AnimatedBuilder(
                animation: appwrite,
                builder: (context, _) => AppwriteStatusPill(status: appwrite.status),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Evaluator / Student Header Card
              GlassCard(
                glowColor: SignVisionTheme.emerald,
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 36,
                      backgroundColor: SignVisionTheme.emerald.withOpacity(0.2),
                      child: const Icon(Icons.person, size: 42, color: SignVisionTheme.emerald),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'FYP Student Evaluator',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'ASL Programmatic Kinematic Trainer',
                      style: TextStyle(color: SignVisionTheme.textSecondary, fontSize: 12),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Real Performance Metrics Cards
              Row(
                children: [
                  Expanded(
                    child: _buildMetricTile(
                      title: 'Pre-Test',
                      val: '$pre / 10',
                      icon: Icons.assignment_late,
                      color: SignVisionTheme.amber,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildMetricTile(
                      title: 'Post-Test',
                      val: '$post / 10',
                      icon: Icons.verified,
                      color: SignVisionTheme.emerald,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _buildMetricTile(
                      title: 'SUS Usability',
                      val: '${sus.toInt()} / 100',
                      icon: Icons.assessment,
                      color: SignVisionTheme.cyan,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildMetricTile(
                      title: 'Alphabet',
                      val: '$learned / 26',
                      icon: Icons.spellcheck,
                      color: SignVisionTheme.purple,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Action Navigation Options
              _buildOptionTile(
                context,
                title: 'SUS Usability Questionnaire',
                icon: Icons.assessment,
                route: AppRoutes.evaluationScreen,
              ),
              _buildOptionTile(
                context,
                title: 'App Settings & Speed Controls',
                icon: Icons.settings,
                route: AppRoutes.settingsScreen,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricTile({
    required String title,
    required String val,
    required IconData icon,
    required Color color,
  }) {
    return GlassCard(
      glowColor: color,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 10),
          Text(
            val,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(color: SignVisionTheme.textSecondary, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionTile(
    BuildContext context, {
    required String title,
    required IconData icon,
    required String route,
  }) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 12),
      onTap: () => Navigator.pushNamed(context, route),
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Icon(icon, color: SignVisionTheme.emerald),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 14),
            ),
          ),
          const Icon(Icons.chevron_right, color: SignVisionTheme.textSecondary),
        ],
      ),
    );
  }
}
