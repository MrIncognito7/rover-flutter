import 'package:flutter/material.dart';

import '../theme/rover_colors.dart';

class AuthBackground extends StatelessWidget {
  const AuthBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const ColoredBox(color: RoverColors.background),
        const Positioned(
          top: -150,
          right: -120,
          child: _AmbientGlow(color: RoverColors.lavender, size: 300),
        ),
        const Positioned(
          bottom: -180,
          left: -150,
          child: _AmbientGlow(color: Color(0xFF70568F), size: 320),
        ),
        Positioned.fill(child: child),
      ],
    );
  }
}

class _AmbientGlow extends StatelessWidget {
  const _AmbientGlow({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color.withValues(alpha: 0.12), Colors.transparent],
          ),
        ),
      ),
    );
  }
}
