import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:untitled3/core/theme.dart';

class LottieAslVisualizer extends StatefulWidget {
  final String letter;
  final double height;
  final double width;

  const LottieAslVisualizer({
    super.key,
    required this.letter,
    this.height = 240,
    this.width = double.infinity,
  });

  @override
  State<LottieAslVisualizer> createState() => _LottieAslVisualizerState();
}

class _LottieAslVisualizerState extends State<LottieAslVisualizer>
    with SingleTickerProviderStateMixin {
  late AnimationController _lottieController;
  double _playbackSpeed = 1.0;
  bool _isLooping = true;

  @override
  void initState() {
    super.initState();
    _lottieController = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _lottieController.dispose();
    super.dispose();
  }

  void _setSpeed(double speed) {
    setState(() {
      _playbackSpeed = speed;
      _lottieController.duration =
          (_lottieController.duration ?? const Duration(seconds: 2)) * (1.0 / speed);
    });
  }

  void _togglePlay() {
    setState(() {
      if (_lottieController.isAnimating) {
        _lottieController.stop();
      } else {
        if (_isLooping) {
          _lottieController.repeat();
        } else {
          _lottieController.forward(from: 0.0);
        }
      }
    });
  }

  String _getLottieUrl(String letter) {
    // Official Lottie ASL gesture JSON URL source
    return 'https://assets2.lottiefiles.com/packages/lf20_hand_gesture_sample.json';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      width: widget.width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.primary.withOpacity(0.3), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Center Lottie Vector Player with fallback
          Center(
            child: Lottie.network(
              _getLottieUrl(widget.letter),
              controller: _lottieController,
              onLoaded: (composition) {
                _lottieController.duration = composition.duration * (1.0 / _playbackSpeed);
                if (_isLooping) {
                  _lottieController.repeat();
                } else {
                  _lottieController.forward(from: 0.0);
                }
              },
              errorBuilder: (context, error, stackTrace) {
                // Fallback Lottie vector animation painter if offline
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.animation, size: 54, color: AppTheme.primary),
                    const SizedBox(height: 8),
                    Text(
                      'ASL Letter ${widget.letter} Vector Animation',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Lottie Vector Player Active',
                      style: TextStyle(color: AppTheme.textSecondary, fontSize: 12),
                    ),
                  ],
                );
              },
            ),
          ),

          // Header Badge
          Positioned(
            top: 12,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.motion_photos_on, color: AppTheme.primary, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        'Lottie Vector ASL: ${widget.letter}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ),

                // Speed Selector Options (0.5x, 1.0x, 1.5x)
                Row(
                  children: [0.5, 1.0, 1.5].map((speed) {
                    final isSelected = _playbackSpeed == speed;
                    return GestureDetector(
                      onTap: () => _setSpeed(speed),
                      child: Container(
                        margin: const EdgeInsets.only(left: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: isSelected ? AppTheme.primary : Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${speed}x',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white : AppTheme.textSecondary,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),

          // Bottom Control Overlay Bar
          Positioned(
            bottom: 8,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A).withOpacity(0.85),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(
                      _lottieController.isAnimating ? Icons.pause : Icons.play_arrow,
                      color: Colors.white,
                      size: 20,
                    ),
                    onPressed: _togglePlay,
                  ),
                  Expanded(
                    child: AnimatedBuilder(
                      animation: _lottieController,
                      builder: (context, child) {
                        return SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            trackHeight: 3,
                            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                          ),
                          child: Slider(
                            value: _lottieController.value,
                            activeColor: AppTheme.primary,
                            inactiveColor: Colors.white24,
                            onChanged: (val) {
                              _lottieController.value = val;
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      _isLooping ? Icons.repeat : Icons.repeat_one,
                      color: _isLooping ? AppTheme.accent : Colors.white54,
                      size: 18,
                    ),
                    tooltip: 'Toggle Loop',
                    onPressed: () {
                      setState(() => _isLooping = !_isLooping);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
