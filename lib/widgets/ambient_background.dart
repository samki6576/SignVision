import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:untitled3/config/app_theme.dart';

class AmbientBackground extends StatefulWidget {
  final Widget child;

  const AmbientBackground({super.key, required this.child});

  @override
  State<AmbientBackground> createState() => _AmbientBackgroundState();
}

class _AmbientBackgroundState extends State<AmbientBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animController,
      builder: (context, child) {
        final t = _animController.value;
        final orb1X = math.sin(t * math.pi * 2) * 60;
        final orb1Y = math.cos(t * math.pi * 2) * 40;
        final orb2X = math.cos(t * math.pi * 2) * 50;

        return Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                SignVisionTheme.bgDark1,
                SignVisionTheme.bgDark2,
                SignVisionTheme.bgDark3,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              // Emerald Aurora Orb
              Positioned(
                top: -80 + orb1Y,
                left: -60 + orb1X,
                child: Container(
                  width: 320,
                  height: 320,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        SignVisionTheme.emerald.withOpacity(0.18),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              // Cyan Aurora Orb
              Positioned(
                bottom: -100 - orb1Y,
                right: -80 + orb2X,
                child: Container(
                  width: 360,
                  height: 360,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        SignVisionTheme.cyan.withOpacity(0.15),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              // Amber Accent Orb
              Positioned(
                top: 240 + orb1X * 0.5,
                right: 20 + orb1Y * 0.5,
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        SignVisionTheme.amber.withOpacity(0.12),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              widget.child,
            ],
          ),
        );
      },
    );
  }
}
