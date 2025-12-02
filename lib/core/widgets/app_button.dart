import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double? height;
  final double? width;
  final Color? startColor;
  final Color? endColor;
  final double borderRadius;
  final TextStyle? style;
  const AppButton({super.key, required this.text, required this.onPressed, this.height, this.width, this.startColor, this.endColor, required this.borderRadius, this.style});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
            startColor??AppColors.primaryColor.withValues(alpha: 0.7),
             endColor??AppColors.primaryColor,
            ],
          ),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Center(
          child: Text(
            text,
            style:style?? Theme.of(context).textTheme.labelLarge,
          ),
        ),
      ),
    );
  }
}
