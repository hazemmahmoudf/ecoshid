import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../routing/app_router.dart';

class CustomSnackBar {
  static void showSuccess(BuildContext? context, String message) {
    _show(
      context,
      message: message,
      type: ToastificationType.success,
      color: const Color(0xFF4CD964),
      icon: Icons.check_circle_rounded,
    );
  }

  static void showError(BuildContext? context, String message) {
    _show(
      context,
      message: message,
      type: ToastificationType.error,
      color: const Color(0xFFFF6B6B),
      icon: Icons.error_rounded,
    );
  }

  static void showInfo(BuildContext? context, String message) {
    _show(
      context,
      message: message,
      type: ToastificationType.info,
      color: const Color(0xFF5AC8FA),
      icon: Icons.info_rounded,
    );
  }

  static void _show(
      BuildContext? context, {
        required String message,
        required ToastificationType type,
        required Color color,
        required IconData icon,
      }) {
    final ctx = context ?? AppRouter.navigatorKey.currentContext;
    if (ctx == null) return;

    toastification.show(
      context: ctx,
      type: type,
      style: ToastificationStyle.flatColored,
      alignment: Alignment.topCenter,
      autoCloseDuration: const Duration(seconds: 4),
      animationDuration: const Duration(milliseconds: 400),
      showProgressBar: false,
      dragToClose: true,
      pauseOnHover: true,



      icon: Container(
        padding: EdgeInsets.all(6.w),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 20.sp),
      ),

      title: null,

      description: Text(
        message,
        softWrap: true,
        maxLines: 5,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: Colors.white,
          fontSize: 13.sp,
          fontWeight: FontWeight.w600,
          height: 1.3,
        ),
      ),

      backgroundColor: const Color(0xFF1E1E1E).withOpacity(0.98),
      primaryColor: color,

      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      margin: EdgeInsets.only(top: 12.h, left: 16.w, right: 16.w),
      borderRadius: BorderRadius.circular(20.r),

      closeButtonShowType: CloseButtonShowType.none,
      applyBlurEffect: true,
    );
  }
}