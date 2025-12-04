import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import '../../../../../core/constants/app_colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.height = 52,
    this.borderRadius = 16,
    this.gradient,
    this.expand = true,
  });

  final VoidCallback onPressed;
  final Widget child;
  final double height;
  final double borderRadius;
  final Gradient? gradient;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final defaultGradient = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [AppColors.primaryColor, AppColors.kColor],
    );

    final button = DecoratedBox(
      decoration: BoxDecoration(
        gradient: gradient ?? defaultGradient,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(borderRadius),
        child: Container(
          height: height,
          alignment: Alignment.center,
          child: child, // هنا بقى تحط: Text / Icon / Row …
        ),
      ),
    );

    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}
