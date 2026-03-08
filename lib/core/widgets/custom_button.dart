import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../constants/app_colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.onPressed,
    required this.child,
    this.height = 52,
    this.borderRadius = 16,
    this.expand = true,
    this.isActive = true,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    this.minWidth = 64,
    this.color,
    this.borderWidth,
    this.isLoading = false,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final double height;
  final double borderRadius;
  final bool expand;
  final bool isActive;
  final Color? color;
  final EdgeInsetsGeometry padding;
  final double minWidth;
  final double? borderWidth;
  final bool isLoading;

  double _responsiveSize(double baseSize) {
    if (ScreenUtil().screenWidth > 400) {
      return baseSize * (ScreenUtil().screenWidth / 375);
    }
    return baseSize;
  }

  @override
  Widget build(BuildContext context) {
    final buttonColor = isLoading
        ? (color ?? const Color.fromARGB(255, 132, 230, 168))
        : (color ?? AppColors.primaryColor);

    final defaultGradient = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [AppColors.primaryColor, AppColors.kColor],
    );

    final button = Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(_responsiveSize(borderRadius).r),
      child: Ink(
        decoration: BoxDecoration(
          color: isActive
              ? (isLoading ? buttonColor : null)
              : (color ?? AppColors.borderLineColor),
          gradient: isActive && !isLoading ? defaultGradient : null,
          borderRadius: BorderRadius.circular(_responsiveSize(borderRadius).r),
          border: borderWidth != null
              ? Border.all(
                  width: _responsiveSize(borderWidth!).w,
                  color: AppColors.labelsColor,
                )
              : null,
        ),
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(_responsiveSize(borderRadius).r),
          child: Container(
            height: _responsiveSize(height).h,
            padding: EdgeInsets.symmetric(
              horizontal: _responsiveSize(
                (padding as EdgeInsets).horizontal / 2,
              ),
              vertical: _responsiveSize((padding as EdgeInsets).vertical / 2),
            ),
            alignment: Alignment.center,
            child: isLoading
                ? Skeletonizer(
                    enabled: true,
                    effect: const PulseEffect(
                      from: Colors.white24,
                      to: Colors.white54,
                      duration: Duration(milliseconds: 800),
                    ),
                    child: Bone.circle(size: 20.w),
                  )
                : FittedBox(fit: BoxFit.scaleDown, child: child),
          ),
        ),
      ),
    );

    if (expand) {
      return SizedBox(width: double.infinity, child: button);
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final hasBoundedWidth = constraints.maxWidth < double.infinity;

        if (hasBoundedWidth) {
          return SizedBox(width: constraints.maxWidth, child: button);
        } else {
          return ConstrainedBox(
            constraints: BoxConstraints(minWidth: _responsiveSize(minWidth).w),
            child: button,
          );
        }
      },
    );
  }
}