import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:untitled3/config/app_theme.dart';
import 'package:untitled3/core/routes.dart';
import 'package:untitled3/services/appwrite_service.dart';
import 'package:untitled3/services/storage_service.dart';
import 'package:untitled3/widgets/ambient_background.dart';
import 'package:untitled3/widgets/appwrite_status_pill.dart';
import 'package:untitled3/widgets/glass_card.dart';
import 'package:untitled3/widgets/score_gauge.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final StorageService _storage = StorageService();

  @override
  Widget build(BuildContext context) {
    final appwrite = AppwriteService();
    final pre = _storage.getPreTestScore();
    final post = _storage.getPostTestScore();
    final bestQuiz = _storage.getBestQuizScore();
    final sus = _storage.getLastSusScore();
    final learned = _storage.getLearnedLettersCount();

    return AmbientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.pan_tool, color: SignVisionTheme.emerald),
              SizedBox(width: 8),
              Text(
                'SIGN VISION',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2.0,
                  fontSize: 22,
                ),
              ),
            ],
          ),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hero Tagline
              const Text(
                'Programmatic ASL Avatar & Fingerspelling Trainer',
                style: TextStyle(
                  color: SignVisionTheme.textSecondary,
                  fontSize: 13,
                  letterSpacing: 0.5,
                ),
              ).animate().fadeIn(duration: 400.ms),

              const SizedBox(height: 20),

              // Summary Stats Row
              Row(
                children: [
                  Expanded(
                    child: ScoreGauge(
                      score: (learned / 26 * 100),
                      label: '$learned / 26',
                      subLabel: 'Mastered',
                      color: SignVisionTheme.emerald,
                      size: 110,
                    ),
                  ),
                  Expanded(
                    child: ScoreGauge(
                      score: bestQuiz.toDouble(),
                      label: '$bestQuiz%',
                      subLabel: 'Best Quiz',
                      color: SignVisionTheme.cyan,
                      size: 110,
                    ),
                  ),
                  Expanded(
                    child: ScoreGauge(
                      score: sus,
                      label: '${sus.toInt()}',
                      subLabel: 'SUS Score',
                      color: SignVisionTheme.amber,
                      size: 110,
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 200.ms, duration: 500.ms),

              const SizedBox(height: 24),

              // Navigation Cards Grid
              const Text(
                'Modules & Features',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.15,
                children: [
                  _buildNavCard(
                    context,
                    title: 'ASL Translator',
                    desc: 'Avatar & 5-finger hand',
                    icon: Icons.translate,
                    color: SignVisionTheme.emerald,
                    route: AppRoutes.translatorScreen,
                  ),
                  _buildNavCard(
                    context,
                    title: 'Dictionary',
                    desc: 'A–Z & Signs catalog',
                    icon: Icons.book,
                    color: SignVisionTheme.cyan,
                    route: AppRoutes.dictionaryScreen,
                  ),
                  _buildNavCard(
                    context,
                    title: 'Skit Theater',
                    desc: 'Full-body avatar skits',
                    icon: Icons.theater_comedy,
                    color: SignVisionTheme.amber,
                    route: AppRoutes.skitTheaterScreen,
                  ),
                  _buildNavCard(
                    context,
                    title: 'Practice & Quiz',
                    desc: 'Pre/Post Test evaluation',
                    icon: Icons.quiz,
                    color: SignVisionTheme.purple,
                    route: AppRoutes.practiceScreen,
                  ),
                  _buildNavCard(
                    context,
                    title: 'SUS Evaluation',
                    desc: '10-Item Usability Scale',
                    icon: Icons.assessment,
                    color: SignVisionTheme.rose,
                    route: AppRoutes.evaluationScreen,
                  ),
                  _buildNavCard(
                    context,
                    title: 'Settings',
                    desc: 'Speed & Mirror controls',
                    icon: Icons.settings,
                    color: Colors.grey,
                    route: AppRoutes.settingsScreen,
                  ),
                ],
              ).animate().fadeIn(delay: 350.ms, duration: 500.ms),

              const SizedBox(height: 24),

              // Attribution Footer Banner
              GlassCard(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.verified, color: SignVisionTheme.emerald),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'FYP Academic Attribution',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Deterministic Procedural Kinematic Animation Engine • 0 External Asset Dependencies',
                            style: TextStyle(color: SignVisionTheme.textSecondary, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavCard(
    BuildContext context, {
    required String title,
    required String desc,
    required IconData icon,
    required Color color,
    required String route,
  }) {
    return GlassCard(
      onTap: () => Navigator.pushNamed(context, route),
      glowColor: color,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.white),
          ),
          const SizedBox(height: 2),
          Text(
            desc,
            style: const TextStyle(color: SignVisionTheme.textSecondary, fontSize: 11),
          ),
        ],
      ),
    );
  }
}
