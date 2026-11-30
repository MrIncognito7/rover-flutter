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
          imageFilter: ui.ImageFilter.blur(sigmaX: 1.5, sigmaY: 1.8),
          child: Image.asset(
            'assets/images/city_background_try.jpg',
            fit: BoxFit.cover,
            alignment: Alignment.center,
            semanticLabel: 'City at night background',
          ),
        ),
        ColoredBox(color: RoverColors.background.withValues(alpha: 0.05)),
        Positioned.fill(child: child),
      ],
    );
  }
}
