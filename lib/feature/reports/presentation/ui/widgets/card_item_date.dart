import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';

class CardItemDate extends StatelessWidget {
  const CardItemDate({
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
    final Color bgColor = selected ? AppColors.primaryColor : Colors.white.withAlpha(20);

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeInOut,
          margin: EdgeInsets.only(right: 10.w),
          padding: EdgeInsets.symmetric(
            vertical: 8.h,
            horizontal: 25.w,
          ),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: AutoSizeText(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontSize: 20,
            ),
            maxFontSize: 15,
            minFontSize: 10,
          ),        ),
      ),
    );
  }

}