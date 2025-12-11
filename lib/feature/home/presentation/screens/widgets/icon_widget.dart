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
    this.iconColor = Colors.white,
    this.onTap,
    this.isActive = false,
    this.isDevice = true,
  });

  final String icon;
  final double borderRadius;
  final double width;
  final double height;
  final Color iconColor;
  final VoidCallback? onTap;
  final bool isActive;
  final bool isDevice;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: AppColors.labelsColor.withOpacity(0.2),
          borderRadius: BorderRadius.circular(borderRadius.r),
          //border: Border.all(color: AppColors.secondaryTextColor, width: 0.5.w),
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
          color: isActive
              ? AppColors.primaryColor
              : AppColors.secondaryTextColor,
        ),
      ),
    );
  }
}
