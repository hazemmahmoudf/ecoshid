// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ecoshid/core/constants/app_colors.dart';

class CircularIconWidget extends StatelessWidget {
  const CircularIconWidget({
    super.key,
    required this.icon,
    this.iconSize = 30,
    this.isActive = false,
    this.bgColor = const Color.fromARGB(255, 41, 41, 41),
  });

  final String icon;
   final double iconSize;
  final bool isActive;
  final Color bgColor;

  @override
  Widget build(BuildContext context) {
    final Color iconColor = isActive ? AppColors.primaryColor : AppColors.secondaryTextColor;

    return Container(
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle, 
      ),
      child: Center(
        child: _buildIcon(iconColor),
      ),
    );
  }

  Widget _buildIcon(Color iconColor) {
    // Check if icon is a URL or a local asset
    if (icon.startsWith('http://') || icon.startsWith('https://')) {
      // Network SVG image - use SvgPicture.network
      return SvgPicture.network(
        icon,
        width: iconSize.w,
        height: iconSize.h,
        color: iconColor,
        placeholderBuilder: (context) => SizedBox(
          width: iconSize.w,
          height: iconSize.h,
          child: const CircularProgressIndicator(
            strokeWidth: 2,
          ),
        ),
        colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
        errorBuilder: (context, error, stackTrace) {
          // Fallback icon when SVG fails to load
          return Icon(
            Icons.image_not_supported,
            size: iconSize.w,
            color: iconColor,
          );
        },
      );
    } else {
      // Local asset - use SvgPicture.asset
      return SvgPicture.asset(
        icon,
        width: iconSize.w,  
        height: iconSize.h,
        color: iconColor,
      );
    }
  }
}