import 'package:flutter/material.dart';
import 'package:untitled3/core/routes.dart';
import 'package:untitled3/core/theme.dart';
import 'package:untitled3/widgets/custom_button.dart';

class SkillQuizScreen extends StatefulWidget {
  const SkillQuizScreen({super.key});

  @override
  State<SkillQuizScreen> createState() => _SkillQuizScreenState();
}

class _SkillQuizScreenState extends State<SkillQuizScreen> {
  int _selectedIndex = 0;

  final List<String> _options = [
    'I am completely new to ASL',
    'I know a few basic letters (A, B, C)',
    'I can fingerspell words slowly',
    'I am fluent and looking to practice speed',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Skill Placement')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'How much ASL do you know? 🤟',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'We will personalize your starting curriculum level based on your choice.',
                style: TextStyle(color: AppTheme.textSecondary),
              ),
              const SizedBox(height: 32),
              ...List.generate(_options.length, (idx) {
                final isSelected = _selectedIndex == idx;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedIndex = idx;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: isSelected ? AppTheme.primary.withOpacity(0.1) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected ? AppTheme.primary : const Color(0xFFE2E8F0),
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Radio<int>(
                          value: idx,
                          groupValue: _selectedIndex,
                          activeColor: AppTheme.primary,
                          onChanged: (val) {
                            if (val != null) setState(() => _selectedIndex = val);
                          },
                        ),
                        Expanded(
                          child: Text(
                            _options[idx],
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              const Spacer(),
              CustomButton(
                text: 'Finish Setup',
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.mainScaffold,
                    (route) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
