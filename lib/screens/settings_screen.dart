import 'package:flutter/material.dart';
import 'package:untitled3/config/app_theme.dart';
import 'package:untitled3/services/appwrite_service.dart';
import 'package:untitled3/services/storage_service.dart';
import 'package:untitled3/widgets/ambient_background.dart';
import 'package:untitled3/widgets/glass_card.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final StorageService _storage = StorageService();
  final AppwriteService _appwrite = AppwriteService();

  late double _speed;
  late bool _slowMode;
  late bool _mirrorHand;
  late bool _ambientBg;

  @override
  void initState() {
    super.initState();
    _speed = _storage.getPlaybackSpeed();
    _slowMode = _storage.getSlowMode();
    _mirrorHand = _storage.getMirrorHand();
    _ambientBg = _storage.getAmbientBg();
  }

  @override
  Widget build(BuildContext context) {
    return AmbientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('App Settings')),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Playback Speed',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('${_speed.toStringAsFixed(1)}x', style: const TextStyle(fontWeight: FontWeight.bold)),
                      Expanded(
                        child: Slider(
                          value: _speed,
                          min: 0.5,
                          max: 1.5,
                          divisions: 10,
                          label: '${_speed.toStringAsFixed(1)}x',
                          onChanged: (v) {
                            setState(() => _speed = v);
                            _storage.setPlaybackSpeed(v);
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            GlassCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Slow Mode (0.5x)'),
                    subtitle: const Text('Slow down fingerspelling animations'),
                    value: _slowMode,
                    onChanged: (v) {
                      setState(() => _slowMode = v);
                      _storage.setSlowMode(v);
                    },
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Mirror ASL Hand'),
                    subtitle: const Text('Flip hand orientation horizontally'),
                    value: _mirrorHand,
                    onChanged: (v) {
                      setState(() => _mirrorHand = v);
                      _storage.setMirrorHand(v);
                    },
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Ambient Aurora Orbs'),
                    subtitle: const Text('Floating background particle glows'),
                    value: _ambientBg,
                    onChanged: (v) {
                      setState(() => _ambientBg = v);
                      _storage.setAmbientBg(v);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            GlassCard(
              child: ListTile(
                title: const Text('Test Appwrite Cloud Connection'),
                trailing: const Icon(Icons.cloud_sync, color: SignVisionTheme.emerald),
                onTap: () async {
                  await _appwrite.checkConnection();
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Appwrite Status: ${_appwrite.status.name}')),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
