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
        child: SvgPicture.asset(
          icon,
          width: iconSize.w,  
          height: iconSize.h,
          color: iconColor,
        ),
      ),
    );
  }
}