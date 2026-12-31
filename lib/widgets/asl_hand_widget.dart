import 'package:flutter/material.dart';
import 'package:untitled3/models/sign_models.dart';
import 'package:untitled3/widgets/asl_hand_painter.dart';

class AslHandWidget extends StatelessWidget {
  final HandPose pose;
  final bool mirror;
  final Duration duration;

  const AslHandWidget({
    super.key,
    required this.pose,
    this.mirror = false,
    this.duration = const Duration(milliseconds: 350),
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.0,
      child: TweenAnimationBuilder<HandPose>(
        tween: HandPoseTween(begin: pose, end: pose),
        duration: duration,
        curve: Curves.easeInOutCubic,
        builder: (context, animatedPose, _) {
          return CustomPaint(
            painter: AslHandPainter(pose: animatedPose, mirror: mirror),
            child: const SizedBox.expand(),
          );
        },
      ),
    );
  }
}
