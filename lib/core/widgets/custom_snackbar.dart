import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:toastification/toastification.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';
import '../routing/app_router.dart';

class CustomSnackBar {
  static void showSuccess(BuildContext? context, String message) => _show(context, message, AppColors.primaryColor);

  static void showError(BuildContext? context, String message) => _show(context, message, AppColors.errorColor);

  static void _show(BuildContext? context, String message, Color color) {
    final ctx = context ?? AppRouter.navigatorKey.currentContext;
    if (ctx == null) return;

    toastification.showCustom(
      context: ctx,
      alignment: Alignment.topCenter,
      autoCloseDuration: const Duration(seconds: 4),
      builder: (context, item) {
        return Align(
          alignment: Alignment.topCenter,
          child: Container(
            constraints: BoxConstraints(maxWidth: 0.9.sw),
            margin: EdgeInsets.only(top: 10.h),
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: AppColors.bgCardColor,
              borderRadius: BorderRadius.circular(10.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.backGroundColor.withValues(alpha: 0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.circle, color: color, size: 10.sp),
                Gap(10.w),
                Flexible(
                  child: Text(
                    message,
                    style:Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.background2Color
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
