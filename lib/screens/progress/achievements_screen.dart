import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:untitled3/core/theme.dart';
import 'package:untitled3/services/progress_service.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final badges = ProgressService().getBadges();

    return Scaffold(
      appBar: AppBar(title: const Text('Achievements & Badges')),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: badges.length,
        itemBuilder: (context, index) {
          final badge = badges[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: badge.isUnlocked ? AppTheme.accent : const Color(0xFFE2E8F0),
                width: badge.isUnlocked ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: badge.isUnlocked
                        ? AppTheme.accent.withOpacity(0.15)
                        : Colors.grey.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    badge.isUnlocked ? Icons.emoji_events : Icons.lock_outline,
                    color: badge.isUnlocked ? AppTheme.accent : Colors.grey,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        badge.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: badge.isUnlocked
                              ? AppTheme.textPrimary
                              : AppTheme.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        badge.description,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      if (badge.isUnlocked) ...[
                        const SizedBox(height: 4),
                        Text(
                          'Unlocked ${badge.unlockedDate}',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ).animate().fadeIn(delay: (120 * index).ms, duration: 400.ms).slideY(begin: 0.15, end: 0);
        },
      ),
    );
  }
}
