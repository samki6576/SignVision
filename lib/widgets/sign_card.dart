import 'package:flutter/material.dart';
import 'package:untitled3/config/app_theme.dart';
import 'package:untitled3/models/sign_models.dart';
import 'package:untitled3/widgets/glass_card.dart';

class SignCard extends StatelessWidget {
  final SignModel sign;
  final VoidCallback onTap;

  const SignCard({super.key, required this.sign, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: SignVisionTheme.emerald.withOpacity(0.15),
              shape: BoxShape.circle,
              border: Border.all(color: SignVisionTheme.emerald.withOpacity(0.4)),
            ),
            child: Center(
              child: Text(
                sign.letter,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: SignVisionTheme.emerald,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            sign.title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            sign.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              color: SignVisionTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
