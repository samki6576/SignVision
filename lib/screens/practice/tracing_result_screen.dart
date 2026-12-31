import 'package:flutter/material.dart';
import 'package:untitled3/core/routes.dart';
import 'package:untitled3/core/theme.dart';
import 'package:untitled3/models/practice_model.dart';
import 'package:untitled3/widgets/custom_button.dart';

class TracingResultScreen extends StatelessWidget {
  const TracingResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final score = (ModalRoute.of(context)?.settings.arguments as TracingScore?) ??
        TracingScore(
          letter: 'A',
          accuracyScore: 88.0,
          xpEarned: 35,
          stars: 3,
          feedback: 'Excellent hand gesture accuracy!',
        );

    return Scaffold(
      appBar: AppBar(title: const Text('Session Result')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_circle, size: 72, color: AppTheme.primary),
              ),
              const SizedBox(height: 24),
              Text(
                'Score: ${score.accuracyScore.toInt()}%',
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                score.feedback,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: AppTheme.textSecondary),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (idx) {
                  return Icon(
                    idx < score.stars ? Icons.star : Icons.star_border,
                    size: 40,
                    color: AppTheme.accent,
                  );
                }),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.bolt, color: AppTheme.accent),
                    const SizedBox(width: 8),
                    Text(
                      'Earned +${score.xpEarned} XP Today!',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              CustomButton(
                text: 'Next Lesson',
                onPressed: () {
                  Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.lessonComplete,
                    arguments: score,
                  );
                },
              ),
              const SizedBox(height: 12),
              CustomButton(
                text: 'Try Again',
                isSecondary: true,
                onPressed: () {
                  Navigator.pushReplacementNamed(context, AppRoutes.tracingPractice);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
