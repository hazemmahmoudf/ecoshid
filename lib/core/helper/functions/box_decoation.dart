import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constants/app_colors.dart';

BoxDecoration kBoxDecoration(Color boxShadoColor) {
    return BoxDecoration(
      color: AppColors.backGroundColor.withOpacity(00.15),
      borderRadius: BorderRadius.circular(22),
      boxShadow: [
        BoxShadow(
          color: boxShadoColor,
          blurRadius: 12.r,
          offset: Offset(0, 10.h),
        ),
      ],
    );
  }