import 'package:flutter/material.dart';

import 'dart:ui' as ui;

import '../theme/rover_colors.dart';

class AuthBackground extends StatelessWidget {
  const AuthBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        ImageFiltered(
          imageFilter: ui.ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: Image.asset(
            'assets/images/sunset_background.jpg',
            fit: BoxFit.cover,
            semanticLabel: 'Sunset background',
          ),
        ),
        ColoredBox(color: RoverColors.background.withValues(alpha: 0.22)),
        Positioned.fill(child: child),
      ],
    );
  }
}
