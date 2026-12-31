import 'package:flutter/material.dart';
import 'package:untitled3/config/app_theme.dart';
import 'package:untitled3/data/default_skit_data.dart';
import 'package:untitled3/models/skit_models.dart';
import 'package:untitled3/services/skit_controller.dart';
import 'package:untitled3/widgets/ambient_background.dart';
import 'package:untitled3/widgets/cartoon_avatar_widget.dart';
import 'package:untitled3/widgets/glass_card.dart';
import 'package:untitled3/widgets/glow_button.dart';

class SkitTheaterScreen extends StatefulWidget {
  const SkitTheaterScreen({super.key});

  @override
  State<SkitTheaterScreen> createState() => _SkitTheaterScreenState();
}

class _SkitTheaterScreenState extends State<SkitTheaterScreen> {
  final SkitController _skitController = SkitController();
  final List<SkitModel> _skits = DefaultSkitData.getSkits();
  SkitModel? _activeSkit;

  @override
  void initState() {
    super.initState();
    _skitController.addListener(_refresh);
    _skitController.init();
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _skitController.removeListener(_refresh);
    _skitController.dispose();
    super.dispose();
  }

  void _playSkit(SkitModel skit) {
    setState(() => _activeSkit = skit);
    _skitController.runGreetingSkit();
  }

  @override
  Widget build(BuildContext context) {
    return AmbientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('Avatar Skit Theater')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Main Theater Stage Viewport
              GlassCard(
                glowColor: SignVisionTheme.amber,
                child: Column(
                  children: [
                    const Text(
                      '🎭 Live Animated Stage',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: SignVisionTheme.amber,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 260),
                      child: CartoonAvatarWidget(pose: _skitController.avatarPose),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Action: ${_skitController.status}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Select Skit Sequence',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 12),

              ..._skits.map((skit) {
                final isPlaying = _activeSkit?.id == skit.id && _skitController.isBusy;
                return GlassCard(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              skit.title,
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                          GlowButton(
                            text: isPlaying ? 'Playing' : 'Play Skit',
                            color: isPlaying ? SignVisionTheme.amber : SignVisionTheme.emerald,
                            isLoading: isPlaying,
                            onPressed: () => _playSkit(skit),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        skit.description,
                        style: const TextStyle(color: SignVisionTheme.textSecondary, fontSize: 12),
                      ),
                      const Divider(height: 20),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: skit.steps.map((s) {
                          return Chip(
                            backgroundColor: SignVisionTheme.glassBorder,
                            label: Text(s.label, style: const TextStyle(fontSize: 11)),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
