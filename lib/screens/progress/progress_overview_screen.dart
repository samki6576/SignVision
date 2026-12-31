import 'package:flutter/material.dart';
import 'package:untitled3/config/app_theme.dart';
import 'package:untitled3/core/routes.dart';
import 'package:untitled3/services/progress_service.dart';
import 'package:untitled3/services/storage_service.dart';
import 'package:untitled3/widgets/ambient_background.dart';
import 'package:untitled3/widgets/glass_card.dart';

class ProgressOverviewScreen extends StatelessWidget {
  const ProgressOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final progress = ProgressService();
    final storage = StorageService();

    final pre = storage.getPreTestScore();
    final post = storage.getPostTestScore();
    final sus = storage.getLastSusScore();
    final learned = storage.getLearnedLettersCount();

    final today = DateTime.now();
    final lastSevenDays = List.generate(
      7,
      (index) => DateTime(today.year, today.month, today.day)
          .subtract(Duration(days: 6 - index)),
    );
    const weekdays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

    return AmbientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('Real Performance Progress')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Summary Stat Cards
              Row(
                children: [
                  Expanded(
                    child: _buildStatTile(
                      title: 'Current Streak',
                      val: '${progress.currentStreak} Days',
                      icon: Icons.local_fire_department,
                      color: SignVisionTheme.amber,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatTile(
                      title: 'Total XP',
                      val: '${progress.currentXp} XP',
                      icon: Icons.bolt,
                      color: SignVisionTheme.emerald,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _buildStatTile(
                      title: 'Pre ➔ Post Gain',
                      val: '+${((post - pre) * 10)}%',
                      icon: Icons.trending_up,
                      color: SignVisionTheme.cyan,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatTile(
                      title: 'Alphabet Mastery',
                      val: '$learned / 26',
                      icon: Icons.spellcheck,
                      color: SignVisionTheme.purple,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Activity History 7-Day Row
              const Text(
                '7-Day Practice History',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 12),
              GlassCard(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: lastSevenDays
                          .map((date) => SizedBox(
                                width: 32,
                                child: Text(
                                  weekdays[date.weekday - 1],
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: SignVisionTheme.textSecondary,
                                  ),
                                ),
                              ))
                          .toList(),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: lastSevenDays.map((date) {
                        final key =
                            '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
                        final active = progress.practiceDates.contains(key);
                        return Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: active ? SignVisionTheme.emerald : Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: active ? SignVisionTheme.emerald : SignVisionTheme.glassBorder,
                            ),
                          ),
                          child: active
                              ? const Icon(Icons.check, color: Colors.white, size: 18)
                              : null,
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Achievements Navigation
              GlassCard(
                onTap: () => Navigator.pushNamed(context, AppRoutes.achievements),
                glowColor: SignVisionTheme.amber,
                child: Row(
                  children: [
                    const Icon(Icons.emoji_events, color: SignVisionTheme.amber, size: 36),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Achievements & Badges',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'View your unlocked milestones & rewards',
                            style: TextStyle(color: SignVisionTheme.textSecondary, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios, size: 16, color: SignVisionTheme.textSecondary),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatTile({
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
}
