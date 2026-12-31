import 'dart:convert';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_player/video_player.dart';
import 'package:untitled3/services/video_store.dart';

class SignOffScreen extends StatefulWidget {
  const SignOffScreen({super.key});
  @override
  State<SignOffScreen> createState() => _SignOffScreenState();
}

class _SignOffScreenState extends State<SignOffScreen> {
  CameraController? _camera;
  bool _starting = false;
  bool _recording = false;
  String? _error;
  List<Map<String, String>> _clips = [];
  String _targetLetter = 'A';
  final TextEditingController _caption = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadClips();
  }

  Future<void> _loadClips() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('signoff.clips');
    if (raw == null || !mounted) return;
    final values = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
    final clips = values
        .map((item) => item.map((key, value) => MapEntry(key, '$value')))
        .toList();
    final valid = <Map<String, String>>[];
    for (final clip in clips) {
      if (await localVideoExists(clip['path'] ?? '')) valid.add(clip);
    }
    if (mounted) setState(() => _clips = valid);
  }

  Future<void> _prepareCamera() async {
    if (_camera?.value.isInitialized == true || _starting) return;
    setState(() {
      _starting = true;
      _error = null;
    });
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) throw StateError('No camera found.');
      final front = cameras
          .where((camera) => camera.lensDirection == CameraLensDirection.front);
      final description = front.isNotEmpty ? front.first : cameras.first;
      final controller = CameraController(description, ResolutionPreset.medium,
          enableAudio: true);
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() {
        _camera = controller;
        _starting = false;
      });
    } catch (_) {
      if (mounted) {
        setState(() {
          _starting = false;
          _error =
              'Camera unavailable. Check camera and microphone permissions.';
        });
      }
    }
  }

  Future<void> _toggleRecording() async {
    if (_recording) {
      try {
        final video = await _camera!.stopVideoRecording();
        final savedPath = await saveLocalVideo(video);
        final clip = {
          'path': savedPath,
          'letter': _targetLetter,
          'caption': _caption.text.trim(),
          'created': DateTime.now().toIso8601String()
        };
        final prefs = await SharedPreferences.getInstance();
        _clips = [clip, ..._clips];
        await prefs.setString('signoff.clips', jsonEncode(_clips));
        if (mounted) setState(() => _recording = false);
      } catch (_) {
        if (mounted) setState(() => _error = 'Could not save this recording.');
      }
    } else {
      await _prepareCamera();
      if (_camera?.value.isInitialized != true) return;
      try {
        await _camera!.startVideoRecording();
        if (mounted) setState(() => _recording = true);
      } catch (_) {
        if (mounted) setState(() => _error = 'Could not start recording.');
      }
    }
  }

  Future<void> _play(String path) async {
    final player = createLocalVideoPlayer(path);
    await player.initialize();
    if (!mounted) {
      await player.dispose();
      return;
    }
    await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
              content: AspectRatio(
                  aspectRatio: player.value.aspectRatio,
                  child: VideoPlayer(player)),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Close'))
              ],
            ));
    await player.dispose();
  }

  Future<void> _delete(int index) async {
    final clip = _clips.removeAt(index);
    await deleteLocalVideo(clip['path']!);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('signoff.clips', jsonEncode(_clips));
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _caption.dispose();
    final camera = _camera;
    if (camera != null) {
      if (camera.value.isRecordingVideo) camera.stopVideoRecording();
      camera.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Sign-off studio')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          if (_camera?.value.isInitialized == true)
            ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: AspectRatio(
                    aspectRatio: _camera!.value.aspectRatio,
                    child: CameraPreview(_camera!)))
          else
            Container(
                height: 190,
                decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(16)),
                child: Center(
                    child: Text(
                        _starting
                            ? 'Opening camera…'
                            : 'Record a sign-off challenge',
                        style: const TextStyle(color: Colors.white)))),
          if (_error != null)
            Padding(
                padding: const EdgeInsets.only(top: 8),
                child:
                    Text(_error!, style: const TextStyle(color: Colors.red))),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _targetLetter,
            decoration: const InputDecoration(labelText: 'Challenge letter'),
            items: 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
                .split('')
                .map((letter) =>
                    DropdownMenuItem(value: letter, child: Text(letter)))
                .toList(),
            onChanged: _recording
                ? null
                : (value) {
                    if (value != null) setState(() => _targetLetter = value);
                  },
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _caption,
            enabled: !_recording,
            maxLength: 120,
            decoration: const InputDecoration(
                labelText: 'Caption',
                hintText: 'Add a message with your sign-off'),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
              onPressed: _toggleRecording,
              icon: Icon(_recording ? Icons.stop : Icons.fiber_manual_record),
              label: Text(
                  _recording ? 'Stop and save video' : 'Record challenge')),
          const SizedBox(height: 8),
          const Text(
              'Recordings are stored on this device. Online sharing and friend replies need an Appwrite storage bucket and challenge collection.',
              style: TextStyle(fontSize: 12, color: Colors.black54)),
          const SizedBox(height: 24),
          const Text('My recordings',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          if (_clips.isEmpty)
            const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Text('Your saved recordings will appear here.')),
          for (var index = 0; index < _clips.length; index++)
            ListTile(
              leading: const CircleAvatar(child: Icon(Icons.play_arrow)),
              title: Text(
                  'Sign-off · ${DateTime.tryParse(_clips[index]['created'] ?? '')?.toLocal().toString().split('.').first ?? 'Saved clip'}'),
              subtitle: Text((_clips[index]['caption']?.isNotEmpty ?? false)
                  ? _clips[index]['caption']!
                  : 'Saved on this device'),
              onTap: () => _play(_clips[index]['path']!),
              trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => _delete(index)),
            ),
        ]),
      );
}
