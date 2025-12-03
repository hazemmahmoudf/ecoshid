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
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(-1.0, -0.50),
              radius: 1.3,
              colors: [AppColors.kColor, AppColors.backGroundColor],
              stops: [0.0, 1.2],
            ),
          ),
        ),
        child,
      ],
    );
  }
}
