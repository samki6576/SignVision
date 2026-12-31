import 'package:flutter/material.dart';

class LoadingSkeletonScreen extends StatelessWidget {
  const LoadingSkeletonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(width: 180, height: 28, color: Colors.grey.shade300),
              const SizedBox(height: 16),
              Container(width: double.infinity, height: 160, color: Colors.grey.shade200),
              const SizedBox(height: 24),
              Container(width: 140, height: 24, color: Colors.grey.shade300),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: 4,
                  itemBuilder: (_, __) => Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    height: 70,
                    color: Colors.grey.shade200,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
