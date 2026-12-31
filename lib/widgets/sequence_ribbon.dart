import 'package:flutter/material.dart';
import 'package:untitled3/config/app_theme.dart';

class SequenceRibbon extends StatelessWidget {
  final String text;
  final String? activeLetter;

  const SequenceRibbon({
    super.key,
    required this.text,
    this.activeLetter,
  });

  @override
  Widget build(BuildContext context) {
    if (text.isEmpty) return const SizedBox.shrink();

    final letters = text.toUpperCase().split('');

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: SignVisionTheme.glassSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: SignVisionTheme.glassBorder),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.spellcheck, color: SignVisionTheme.emerald, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 6,
              runSpacing: 6,
              children: letters.map((char) {
                final isActive = activeLetter != null && activeLetter == char;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: isActive
                        ? SignVisionTheme.emerald
                        : SignVisionTheme.glassBorder,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                              color: SignVisionTheme.emerald.withOpacity(0.5),
                              blurRadius: 10,
                            ),
                          ]
                        : [],
                  ),
                  child: Text(
                    char,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isActive ? Colors.white : SignVisionTheme.textSecondary,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
