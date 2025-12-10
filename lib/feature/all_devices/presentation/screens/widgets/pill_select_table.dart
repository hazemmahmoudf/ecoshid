import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PillSelectable extends StatelessWidget {
  const PillSelectable({
    super.key,
    required this.label,
    required this.selected,
    this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Color bgColor = selected ? AppColors.secondaryColor : Colors.white.withAlpha(20);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.r),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeInOut,
          padding: EdgeInsets.symmetric(
            vertical: 8.h,   
            horizontal: 38.w,
          ),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(20.r),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: AppTheme.darkTheme.textTheme.headlineMedium
          ),
        ),
      ),
    );
  }
 }
