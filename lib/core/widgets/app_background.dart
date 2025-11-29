import 'package:flutter/material.dart';
import 'package:ecoshid/core/constants/app_colors.dart';

class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(-1.0, -1.0),
              radius: 0.9,
              colors: [
                Color(0xFF0D4F2A),
                AppColors.backGroundColor,
              ],
              stops: [0.0, 1.0],
            ),
          ),
        ),
        child,
      ],
    );
  }
}
