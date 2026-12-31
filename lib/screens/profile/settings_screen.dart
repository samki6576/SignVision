import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _dailyReminders = true;
  bool _haptics = true;
  bool _soundEffects = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('App Settings')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SwitchListTile(
            title: const Text('Daily Reminders'),
            subtitle: const Text('Receive notifications for your daily practice goal'),
            value: _dailyReminders,
            onChanged: (v) => setState(() => _dailyReminders = v),
          ),
          const Divider(),
          SwitchListTile(
            title: const Text('Haptic Feedback'),
            subtitle: const Text('Vibrate during canvas tracing'),
            value: _haptics,
            onChanged: (v) => setState(() => _haptics = v),
          ),
          const Divider(),
          SwitchListTile(
            title: const Text('Sound Effects'),
            subtitle: const Text('Play sound on lesson completion'),
            value: _soundEffects,
            onChanged: (v) => setState(() => _soundEffects = v),
          ),
        ],
      ),
    );
  }
}
