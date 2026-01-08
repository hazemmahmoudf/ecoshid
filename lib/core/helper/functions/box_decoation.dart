// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constants/app_colors.dart';

BoxDecoration kBoxDecoration({
  Color? backgroundColor, // ← لون الخلفية
  Color? boxShadowColor, // ← لون الشادو
  bool hasBoxShadow = true, // ← هل في شادو ولا لأ
  bool isGradient=false
}) {
  return BoxDecoration(
    color: backgroundColor ?? AppColors.backGroundColor.withOpacity(0.15),
    borderRadius: BorderRadius.circular(22.r),
    boxShadow: hasBoxShadow
        ? [
            BoxShadow(
              color: boxShadowColor ?? Colors.black.withOpacity(0.2),
              blurRadius: 12.r,
              offset: Offset(0, 3.h),
            ),
          ]
        : [],
    gradient:(isGradient)? const LinearGradient(colors: [AppColors.primaryColor,
    AppColors.backGroundColor
    ]):null
  );
}
