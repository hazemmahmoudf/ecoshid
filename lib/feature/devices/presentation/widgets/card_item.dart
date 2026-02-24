import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
 
class CardItem extends StatelessWidget {
 const CardItem({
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
          padding: EdgeInsets.symmetric(
            vertical: 6.h,
            horizontal: 14.w,
          ),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(16.r),
          ),
          alignment: Alignment.center,
          child: AutoSizeText(
            label,
            maxLines: 1,
            minFontSize: 11,
            style: Theme.of(context).textTheme.labelSmall?.copyWith( fontSize: 14.sp, ),
          ),
        ),

      ),
    );
  }
 
}