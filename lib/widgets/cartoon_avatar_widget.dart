import 'package:flutter/material.dart';
import 'package:untitled3/models/avatar_models.dart';
import 'package:untitled3/widgets/cartoon_avatar_painter.dart';

class CartoonAvatarWidget extends StatefulWidget {
  final AvatarPose pose;
  final Duration duration;

  const CartoonAvatarWidget({
    super.key,
    required this.pose,
    this.duration = const Duration(milliseconds: 450),
  });

  @override
  State<CartoonAvatarWidget> createState() => _CartoonAvatarWidgetState();
}

class _CartoonAvatarWidgetState extends State<CartoonAvatarWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _idleController;

  @override
  void initState() {
    super.initState();
    _idleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _idleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 0.85,
      child: TweenAnimationBuilder<AvatarPose>(
        tween: AvatarPoseTween(begin: widget.pose, end: widget.pose),
        duration: widget.duration,
        curve: Curves.easeInOutCubic,
        builder: (context, animatedPose, _) {
          return AnimatedBuilder(
            animation: _idleController,
            builder: (context, __) {
              final t = _idleController.value;
              final cycle = t * 3.0;
              final blinkPhase = cycle % 1.0;
              final blink = (blinkPhase > 0.92 && blinkPhase < 0.97) ? 1.0 : 0.0;

              final displayPose = animatedPose.copyWith(
                blink: blink,
              );

              return CustomPaint(
                painter: CartoonAvatarPainter(pose: displayPose),
                child: const SizedBox.expand(),
              );
            },
          );
        },
      ),
    );
  }
}
