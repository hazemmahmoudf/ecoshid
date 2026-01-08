import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class AppBackground extends StatelessWidget {
  final Widget child;
  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration:const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(-0.01, -0.70),
          radius: 1.1,
          colors: [AppColors.kColor, AppColors.backGroundColor],
          stops: [0.1, 1],
        ),
      ),
      child: child,
    );
  }
}
