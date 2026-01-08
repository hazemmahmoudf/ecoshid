import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.height = 52,
    this.color = AppColors.borderLineColor,
    this.borderRadius = 16,
    this.expand = true,
    this.isActive = true,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    this.minWidth = 64, 
  });

  final VoidCallback onPressed;
  final Widget child;
  final double height;
  final double borderRadius;
  final bool expand;
  final bool isActive;
  final Color color;

  final EdgeInsetsGeometry padding;

  /// حد أدنى للعرض لما الزر يكون غير ممتد
  final double minWidth;

  @override
  Widget build(BuildContext context) {
    final defaultGradient = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [AppColors.primaryColor, AppColors.kColor],
    );
    final button = Material(
      color: Colors.transparent, 
      borderRadius: BorderRadius.circular(borderRadius),
      child: Ink(
        decoration: BoxDecoration(
          color: isActive ? null : color,
          gradient: isActive ? defaultGradient : null,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Container(
            // height: height,
            padding: padding, 
            alignment: Alignment.center,
            child: child,
          ),
        ),
      ),
    );

    // if expand = true نخليه ياخد العرض كامل
    if (expand) {
      return SizedBox(width: double.infinity, child: button);
    }

    // if expand = false:
    // - لو الأب مدي عرض محدود (bounded) نوسّع للعرض المتاح.
    // - لو الأب غير محدود العرض نخليه على قد محتواه مع حد أدنى.
    return LayoutBuilder(
      builder: (context, constraints) {
        final hasBoundedWidth = constraints.maxWidth < double.infinity;

        if (hasBoundedWidth) {
          // خُد كل العرض المتاح من الأب
          return SizedBox(width: constraints.maxWidth, child: button);
        } else {
          // اعرض على قد المحتوى مع حد أدنى
          return ConstrainedBox(
            constraints: BoxConstraints(minWidth: minWidth),
            child: button,
          );
        }
      },
    );
  }
}
