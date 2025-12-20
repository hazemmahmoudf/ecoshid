// ignore_for_file: deprecated_member_use

import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class IconWidget extends StatelessWidget {
  const IconWidget({
    super.key,
    required this.icon,
    required this.borderRadius,
    required this.width,
    required this.height,
    this.onTap,
    this.isActive = false,
    this.isDevice = true,
    this.padding = 8,
    this.bgColor =AppColors.labelsColor,
  });

  final String icon;
  final double borderRadius;
  final double width;
  final double height;
  final VoidCallback? onTap;
  final bool isActive;
  final bool isDevice;
  final Color bgColor; 
  final double padding;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(padding.w),
        decoration: BoxDecoration(
          color: bgColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(borderRadius.r),
          border: !isDevice? Border.all(color: AppColors.secondaryTextColor, width: 1.w) : null,
          boxShadow: isDevice
              ? [
                  isActive
                      ? BoxShadow(
                          color: AppColors.primaryColor.withOpacity(0.2),
                          blurRadius: 6.r,
                          offset: Offset(0, 5.h),
                        )
                      : BoxShadow(
                          color: AppColors.secondaryTextColor.withOpacity(0.2),
                          blurRadius: 6.r,
                          offset: Offset(0, 1.h),
                        ),
                ]
              : [],
        ),
        child: SvgPicture.asset(
          icon,
          width: width.w,
          height: height.h,
         color: isDevice 
    ? (isActive 
        ? AppColors.primaryColor 
        : AppColors.secondaryTextColor)
    : AppColors.background2Color,

        ),
      ),
    );
  }
}
