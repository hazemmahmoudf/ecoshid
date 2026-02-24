import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WidgetShowError {
  static SnackBar show(String messageError) {
    return SnackBar(
      margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      content: Text(
        messageError,
        style: TextStyle(
          color: Colors.white,
          fontSize: 14.sp,
          overflow: TextOverflow.ellipsis,
        ),
        maxLines: 2,
      ),
      backgroundColor: AppColors.kColor,
      behavior: SnackBarBehavior.floating,
    );
  }
}
