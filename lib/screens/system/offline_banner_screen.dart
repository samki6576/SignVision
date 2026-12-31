import 'package:flutter/material.dart';

class OfflineBannerScreen extends StatelessWidget {
  const OfflineBannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.wifi_off, size: 72, color: Colors.orange),
              const SizedBox(height: 20),
              const Text(
                "You're Offline",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                "Cached lessons are still available for offline practice.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Back to Lessons'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
