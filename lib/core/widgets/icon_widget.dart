// ignore_for_file: deprecated_member_use

import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/networking/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_icons.dart';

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
    this.bgColor = AppColors.bgCardColor,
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
    final Color iconColor = isDevice
        ? (isActive ? AppColors.primaryColor : AppColors.secondaryTextColor)
        : AppColors.background2Color;

    final Color glowColor = AppColors.primaryColor;

    final double glowOpacity = isDevice ? (isActive ? 0.35 : 0.18) : 0.0;

    final double glowRadius = isDevice ? (isActive ? 0.85 : 0.65) : 0.0;

    // 1. هندلة المسار الأساسي (إذا كان فارغاً)
    String effectiveIcon = icon.trim().isEmpty ? AppIcons.noIconCategory : icon;

    // 2. هندلة الروابط النسبية من السيرفر
    if (!effectiveIcon.startsWith('http') && !effectiveIcon.startsWith('assets/')) {
      effectiveIcon = ApiConstants.apiBaseUrl.replaceAll('api/', '') + effectiveIcon;
    }

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (isDevice && glowOpacity > 0)
            Container(
              width: (width + padding * 2).w,
              height: (height + padding * 2).h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(borderRadius.r),
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: glowRadius,
                  colors: [
                    glowColor.withOpacity(glowOpacity),
                    glowColor.withOpacity(glowOpacity * 0.35),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.55, 1.0],
                ),
              ),
            ),
          Container(
            padding: EdgeInsets.all(padding.w),
            decoration: BoxDecoration(
              color: isDevice ? bgColor.withOpacity(0.35) : Colors.transparent,
              borderRadius: BorderRadius.circular(borderRadius.r),
              border: !isDevice
                  ? Border.all(color: AppColors.labelsColor, width: 1.w)
                  : null,
              boxShadow: isDevice
                  ? [
                      isActive
                          ? BoxShadow(
                              color: AppColors.primaryColor.withOpacity(0.3),
                              blurRadius: 10.r,
                            )
                          : BoxShadow(
                              color: AppColors.secondaryTextColor.withOpacity(
                                0.1,
                              ),
                              blurRadius: 4.r,
                              offset: Offset(0, 5.h),
                            ),
                    ]
                  : [],
            ),
            child: _buildSvgContent(effectiveIcon, iconColor),
          ),
        ],
      ),
    );
  }

  Widget _buildSvgContent(String iconPath, Color iconColor) {
    if (iconPath.startsWith('http')) {
      return SvgPicture.network(
        iconPath,
        width: width.w,
        height: height.h,
        placeholderBuilder: (context) => SizedBox(
          width: width.w,
          height: height.h,
          child: const Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.primaryColor,
            ),
          ),
        ),
        colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
        errorBuilder: (context, error, stackTrace) => _buildFallbackIcon(iconColor),
      );
    } else {
      return SvgPicture.asset(
        iconPath,
        width: width.w,
        height: height.h,
        colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
        errorBuilder: (context, error, stackTrace) => _buildFallbackIcon(iconColor),
      );
    }
  }

  Widget _buildFallbackIcon(Color iconColor) {
    return SvgPicture.asset(
      AppIcons.noIconCategory,
      width: width.w,
      height: height.h,
      colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
    );
  }
}
