import 'package:flutter/material.dart';

import '../theme/rover_colors.dart';

class RoverBrand extends StatelessWidget {
  const RoverBrand({super.key, this.iconSize = 42});

  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(iconSize * 0.12),
        child: ColorFiltered(
          colorFilter: const ColorFilter.mode(
            RoverColors.cream,
            BlendMode.srcIn,
          ),
          child: Image.asset(
            'assets/images/rover_logo.png',
            width: iconSize,
            height: iconSize,
            fit: BoxFit.cover,
            semanticLabel: 'Rover logo',
          ),
        ),
      ),
    );
  }
}
