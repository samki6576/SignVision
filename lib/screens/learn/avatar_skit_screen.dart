import 'package:flutter/material.dart';
import 'package:untitled3/models/sign_models.dart';
import 'package:untitled3/services/skit_controller.dart';
import 'package:untitled3/widgets/asl_hand_widget.dart';
import 'package:untitled3/widgets/cartoon_avatar_widget.dart';

class AvatarSkitScreen extends StatefulWidget {
  const AvatarSkitScreen({super.key});

  @override
  State<AvatarSkitScreen> createState() => _AvatarSkitScreenState();
}

class _AvatarSkitScreenState extends State<AvatarSkitScreen> {
  final SkitController _skit = SkitController();
  final TextEditingController _textController = TextEditingController();
  bool _slowMode = false;
  bool _mirrorHand = false;

  @override
  void initState() {
    super.initState();
    _skit.addListener(_refresh);
    _skit.init();
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _skit.removeListener(_refresh);
    _skit.dispose();
    _textController.dispose();
    super.dispose();
  }

  void _play() {
    FocusScope.of(context).unfocus();
    _skit.playText(
      _textController.text,
      speed: _slowMode ? 0.6 : 1.0,
    );
  }

  @override
  Widget build(BuildContext context) {
    final letters = _skit.handController.data ?? const <String, SignModel>{};

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kinematic Cartoon Avatar'),
        actions: [
          IconButton(
            tooltip: 'Mirror close-up hand',
            icon: Icon(_mirrorHand ? Icons.flip : Icons.flip_outlined),
            onPressed: () => setState(() => _mirrorHand = !_mirrorHand),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _textController,
                              textCapitalization: TextCapitalization.characters,
                              decoration: const InputDecoration(
                                labelText: 'Type word or command',
                                hintText: 'HELLO, HI, SIT, STAND, SKIT',
                                border: OutlineInputBorder(),
                              ),
                              onSubmitted: (_) => _play(),
                            ),
                          ),
                          const SizedBox(width: 8),
                          FilledButton.icon(
                            onPressed: _play,
                            icon: const Icon(Icons.play_arrow),
                            label: const Text('Play'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          FilterChip(
                            label: const Text('Slow mode'),
                            selected: _slowMode,
                            onSelected: (v) => setState(() => _slowMode = v),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => _skit.doHi(),
                            icon: const Icon(Icons.waving_hand),
                            label: const Text('Hi'),
                          ),
                          OutlinedButton.icon(
                            onPressed: _skit.isSitting ? _skit.doStand : _skit.doSit,
                            icon: const Icon(Icons.chair),
                            label: Text(_skit.isSitting ? 'Stand' : 'Sit'),
                          ),
                          FilledButton.tonalIcon(
                            onPressed: _skit.isBusy
                                ? null
                                : () => _skit.runGreetingSkit(),
                            icon: const Icon(Icons.theater_comedy),
                            label: const Text('Run Skit'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth > 720;
                  final avatarCard = Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          Text(
                            'Programmatic Cartoon Avatar',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxHeight: 280),
                            child: CartoonAvatarWidget(pose: _skit.avatarPose),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Status: ${_skit.status}',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  );

                  final handCard = Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          Text(
                            'Programmatic ASL Hand (A–Z)',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxHeight: 280),
                            child: AslHandWidget(
                              pose: _skit.handController.currentPose,
                              mirror: _mirrorHand,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _skit.handController.currentLetter != null
                                ? 'Letter: ${_skit.handController.currentLetter}'
                                : 'Ready for fingerspelling',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  );

                  if (wide) {
                    return Row(
                      children: [
                        Expanded(child: avatarCard),
                        const SizedBox(width: 12),
                        Expanded(child: handCard),
                      ],
                    );
                  }
                  return Column(
                    children: [
                      avatarCard,
                      const SizedBox(height: 12),
                      handCard,
                    ],
                  );
                },
              ),
              const SizedBox(height: 12),
              Text(
                'Alphabet A–Z',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 6),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 58,
                  mainAxisSpacing: 6,
                  crossAxisSpacing: 6,
                ),
                itemCount: letters.length,
                itemBuilder: (context, i) {
                  final key = letters.keys.elementAt(i);
                  final selected = _skit.handController.currentLetter == key;
                  return InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () {
                      _skit.handController.showLetter(key);
                      _textController.text = key;
                    },
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: selected
                            ? Theme.of(context).colorScheme.primaryContainer
                            : Theme.of(context).colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: selected
                              ? Theme.of(context).colorScheme.primary
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Text(
                        key,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                    ),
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
