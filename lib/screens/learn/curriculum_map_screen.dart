import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:untitled3/core/routes.dart';
import 'package:untitled3/core/theme.dart';
import 'package:untitled3/services/curriculum_service.dart';

class CurriculumMapScreen extends StatelessWidget {
  const CurriculumMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final modules = CurriculumService().getModules();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Curriculum Roadmap'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: modules.length,
        itemBuilder: (context, index) {
          final mod = modules[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: mod.isUnlocked ? AppTheme.primary.withOpacity(0.5) : const Color(0xFFE2E8F0),
                width: mod.isUnlocked ? 2 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        mod.title,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: mod.isUnlocked ? AppTheme.textPrimary : AppTheme.textSecondary,
                        ),
                      ),
                    ),
                    Icon(
                      mod.isUnlocked ? Icons.lock_open : Icons.lock_outline,
                      color: mod.isUnlocked ? AppTheme.primary : Colors.grey,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  mod.description,
                  style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: mod.progressPercent,
                          backgroundColor: Colors.grey.shade200,
                          valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primary),
                          minHeight: 8,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${(mod.progressPercent * 100).toInt()}%',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: mod.isUnlocked
                      ? () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.moduleDetail,
                            arguments: mod,
                          );
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mod.isUnlocked ? AppTheme.primary : Colors.grey.shade300,
                    minimumSize: const Size(double.infinity, 44),
                  ),
                  child: Text(mod.isUnlocked ? 'Explore Module' : 'Locked'),
                ),
              ],
            ),
          ).animate().fadeIn(delay: (150 * index).ms, duration: 450.ms).slideY(begin: 0.15, end: 0);
        },
      ),
    );
  }
}
