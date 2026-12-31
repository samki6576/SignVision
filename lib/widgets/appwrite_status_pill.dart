import 'package:flutter/material.dart';
import 'package:untitled3/config/app_theme.dart';
import 'package:untitled3/services/appwrite_service.dart';

class AppwriteStatusPill extends StatelessWidget {
  final AppwriteStatus status;

  const AppwriteStatusPill({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    String text;

    switch (status) {
      case AppwriteStatus.connected:
        color = SignVisionTheme.emerald;
        text = 'Cloud Synced';
        break;
      case AppwriteStatus.syncing:
        color = SignVisionTheme.cyan;
        text = 'Syncing...';
        break;
      case AppwriteStatus.offlineFallback:
        color = SignVisionTheme.amber;
        text = 'Offline Safe';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.4), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: color.withOpacity(0.6), blurRadius: 6),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
