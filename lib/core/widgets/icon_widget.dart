// ignore_for_file: deprecated_member_use

import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/networking/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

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

    this.isLoading = false,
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

  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final Color iconColor = isDevice
        ? (isActive ? AppColors.primaryColor : AppColors.secondaryTextColor)
        : AppColors.background2Color;

    final Color glowColor = AppColors.primaryColor;

    final double glowOpacity = isDevice ? (isActive ? 0.35 : 0.18) : 0.0;
    final double glowRadius = isDevice ? (isActive ? 0.85 : 0.65) : 0.0;

    String effectiveIcon = icon.trim().isEmpty ? AppIcons.noIconCategory : icon;

    if (!effectiveIcon.startsWith('http') && !effectiveIcon.startsWith('assets/')) {
      effectiveIcon = ApiConstants.apiBaseUrl.replaceAll('api/', '') + effectiveIcon;
    }


      if (isLoading) {
        return Container(
          width: (width + padding * 2).sp,
          height: (height + padding * 2).sp,
          decoration: BoxDecoration(
            color: AppColors.bgCardColor.withOpacity(0.3),
            borderRadius: BorderRadius.circular(borderRadius.sp),
          ),
        );
      }
      return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Glow Effect
          if (isDevice && glowOpacity > 0)
            Container(
              width: (width + padding * 2).sp,
              height: (height + padding * 2).sp,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(borderRadius.sp),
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

          // Main Container
          Container(
            padding: EdgeInsets.all(padding.sp),
            decoration: BoxDecoration(
              color: isDevice ? bgColor.withOpacity(0.35) : Colors.transparent,
              borderRadius: BorderRadius.circular(borderRadius.sp),
              border: !isDevice
                  ? Border.all(color: AppColors.labelsColor, width: 1.sp)
                  : null,
              boxShadow: isDevice
                  ? [
                isActive
                    ? BoxShadow(
                  color: AppColors.primaryColor.withOpacity(0.3),
                  blurRadius: 10.sp,
                )
                    : BoxShadow(
                  color: AppColors.secondaryTextColor.withOpacity(0.1),
                  blurRadius: 4.sp,
                  offset: Offset(0, 5.sp),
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
    final double finalWidth = width.sp;
    final double finalHeight = height.sp;

    if (iconPath.startsWith('http')) {
      return SvgPicture.network(
        iconPath,
        width: finalWidth,
        height: finalHeight,
        placeholderBuilder: (context) => SizedBox(
          width: finalWidth,
          height: finalHeight,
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
        width: finalWidth,
        height: finalHeight,
        colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
        errorBuilder: (context, error, stackTrace) => _buildFallbackIcon(iconColor),
      );
    }
  }

  Widget _buildFallbackIcon(Color iconColor) {
    return SvgPicture.asset(
      AppIcons.noIconCategory,
      width: width.sp,
      height: height.sp,
      colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
    );
  }
}
