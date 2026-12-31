import 'package:flutter/material.dart';
import 'package:untitled3/core/routes.dart';
import 'package:untitled3/core/theme.dart';
import 'package:untitled3/services/auth_service.dart';
import 'package:untitled3/services/progress_service.dart';
import 'package:untitled3/widgets/custom_button.dart';

class GoalSelectionScreen extends StatefulWidget {
  const GoalSelectionScreen({super.key});

  @override
  State<GoalSelectionScreen> createState() => _GoalSelectionScreenState();
}

class _GoalSelectionScreenState extends State<GoalSelectionScreen> {
  String _selectedGoal = 'Daily';

  final List<Map<String, String>> _goals = [
    {'title': 'Casual', 'desc': '5 mins / day (20 XP)', 'xp': '20'},
    {'title': 'Daily', 'desc': '15 mins / day (50 XP)', 'xp': '50'},
    {'title': 'Serious', 'desc': '30 mins / day (100 XP)', 'xp': '100'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daily Commitment')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'What is your daily goal? 🎯',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'You can always adjust your practice target later.',
                style: TextStyle(color: AppTheme.textSecondary),
              ),
              const SizedBox(height: 32),
              ..._goals.map((g) {
                final isSelected = _selectedGoal == g['title'];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedGoal = g['title']!;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppTheme.primary.withOpacity(0.1)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected
                            ? AppTheme.primary
                            : const Color(0xFFE2E8F0),
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          isSelected
                              ? Icons.check_circle
                              : Icons.circle_outlined,
                          color: isSelected ? AppTheme.primary : Colors.grey,
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              g['title']!,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              g['desc']!,
                              style: const TextStyle(
                                  color: AppTheme.textSecondary),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
              const Spacer(),
              CustomButton(
                text: 'Continue',
                onPressed: () async {
                  await AuthService().updateGoal(_selectedGoal);
                  final xpGoal = int.parse(_goals.firstWhere(
                      (goal) => goal['title'] == _selectedGoal)['xp']!);
                  await ProgressService().setDailyGoal(xpGoal);
                  if (mounted) {
                    Navigator.pushNamed(context, AppRoutes.skillQuiz);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
