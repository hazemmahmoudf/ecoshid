import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_colors.dart';

class RetryButton extends StatelessWidget {
  const RetryButton({
    super.key,
    required this.text,
    this.onTap,
    this.buttonColor,
    required this.borderColor,
    this.showIcon = false,
    this.fontSize,
    this.icon,
    this.iconColor,
  });
  final String text;
  final VoidCallback? onTap;
  final Color? buttonColor;
  final Color borderColor;
  final bool showIcon;
  final int? fontSize;
  final IconData? icon;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: buttonColor ?? AppColors.primaryColor,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(width: 1.w, color: borderColor),
        ),
        height: 46.h,
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showIcon == true) ...[
                Icon(
                  icon ?? Icons.ios_share_sharp,
                  color: iconColor ?? AppColors.secondaryColor,
                  size: 24.sp,
                ),
                SizedBox(width: 8.w),
              ],
              Flexible(
                child: Text(
                  text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: (fontSize ?? 24).sp,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
