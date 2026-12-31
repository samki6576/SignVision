import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:untitled3/config/app_theme.dart';
import 'package:untitled3/core/routes.dart';
import 'package:untitled3/services/appwrite_service.dart';
import 'package:untitled3/services/progress_service.dart';
import 'package:untitled3/widgets/ambient_background.dart';
import 'package:untitled3/widgets/appwrite_status_pill.dart';
import 'package:untitled3/widgets/glass_card.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final progress = ProgressService();
    final appwrite = AppwriteService();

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
                  letterSpacing: 1.5,
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: AnimatedBuilder(
                animation: appwrite,
                builder: (context, _) => AppwriteStatusPill(status: appwrite.status),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: SignVisionTheme.amber.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: SignVisionTheme.amber.withOpacity(0.4)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.local_fire_department,
                      color: SignVisionTheme.amber, size: 18),
                  const SizedBox(width: 4),
                  Text(
                    '${progress.currentStreak} Days',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: SignVisionTheme.amber,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ).animate().scale(delay: 200.ms, duration: 400.ms),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Daily Progress Goal Card
              GlassCard(
                glowColor: SignVisionTheme.emerald,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Daily Goal',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: SignVisionTheme.emerald.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: SignVisionTheme.emerald.withOpacity(0.4)),
                          ),
                          child: Text(
                            '${progress.todayXpEarned} / ${progress.dailyXpGoal} XP',
                            style: const TextStyle(
                              color: SignVisionTheme.emerald,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    LinearPercentIndicator(
                      lineHeight: 10,
                      percent: (progress.todayXpEarned / progress.dailyXpGoal)
                          .clamp(0.0, 1.0),
                      backgroundColor: Colors.white.withOpacity(0.1),
                      progressColor: SignVisionTheme.emerald,
                      barRadius: const Radius.circular(5),
                      padding: EdgeInsets.zero,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Practice 15 minutes today to maintain your streak!',
                      style: TextStyle(color: SignVisionTheme.textSecondary, fontSize: 13),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.15, end: 0),

              const SizedBox(height: 24),

              // Kinematic Avatar Card Launcher
              GlassCard(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.translatorScreen);
                },
                glowColor: SignVisionTheme.cyan,
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: SignVisionTheme.cyan.withOpacity(0.2),
                        shape: BoxShape.circle,
                        border: Border.all(color: SignVisionTheme.cyan.withOpacity(0.4)),
                      ),
                      child: const Icon(Icons.accessibility_new, color: SignVisionTheme.cyan, size: 30),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Kinematic 2D Avatar & Skits',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Programmatic cartoon avatar & A–Z fingerspelling',
                            style: TextStyle(
                              fontSize: 12,
                              color: SignVisionTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.play_arrow_rounded, color: SignVisionTheme.cyan, size: 36),
                  ],
                ),
              ).animate().fadeIn(delay: 150.ms, duration: 500.ms).slideY(begin: 0.15, end: 0),

              const SizedBox(height: 24),

              // Continue Learning Card
              const Text(
                'Continue Learning',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              GlassCard(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.dictionaryScreen);
                },
                glowColor: SignVisionTheme.emerald,
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: SignVisionTheme.emerald.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: SignVisionTheme.emerald.withOpacity(0.4)),
                      ),
                      child: const Text(
                        'A',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: SignVisionTheme.emerald,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ASL Alphabet · A–Z',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Explore all 26 fingerspelling letters',
                            style: TextStyle(
                              fontSize: 13,
                              color: SignVisionTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.play_circle_fill,
                        color: SignVisionTheme.emerald, size: 36),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms, duration: 500.ms).slideY(begin: 0.15, end: 0),

              const SizedBox(height: 24),

              // Quick Actions
              const Text(
                'Quick Practice Modes',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildQuickCard(
                      context,
                      title: 'Practice Quiz',
                      subtitle: 'Recognition & Spelling',
                      icon: Icons.quiz,
                      color: SignVisionTheme.cyan,
                      onTap: () =>
                          Navigator.pushNamed(context, AppRoutes.practiceScreen),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildQuickCard(
                      context,
                      title: 'SUS Evaluation',
                      subtitle: '10-Item Usability',
                      icon: Icons.assessment,
                      color: SignVisionTheme.rose,
                      onTap: () =>
                          Navigator.pushNamed(context, AppRoutes.evaluationScreen),
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 400.ms, duration: 500.ms).slideY(begin: 0.15, end: 0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GlassCard(
      onTap: onTap,
      glowColor: color,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
            subtitle,
            style: const TextStyle(color: SignVisionTheme.textSecondary, fontSize: 11),
          ),
        ],
      ),
    );
  }
}
