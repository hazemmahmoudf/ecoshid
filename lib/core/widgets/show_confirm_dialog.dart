import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../constants/app_colors.dart';
import 'custom_button.dart';

void showConfirmDialog({
  required BuildContext context,
  required String title,
  TextAlign titleAlign = TextAlign.center,
  required String cancelText,
  required VoidCallback onCancel,
  required String confirmText,
  required VoidCallback onConfirm,
  Color? confirmButtonColor,
}) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: '',
    barrierColor: Colors.black.withValues(alpha: 0.5),
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (context, anim1, anim2) => const SizedBox.shrink(),
    transitionBuilder: (context, anim1, anim2, child) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: anim1.value * 5, sigmaY: anim1.value * 5),
        child: FadeTransition(
          opacity: anim1,
          child: Center(
            child: Material(
              color: Colors.transparent,
              child: Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 24.w),
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(color: AppColors.bgCardColor, borderRadius: BorderRadius.circular(20.r)),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: titleAlign == TextAlign.left
                      ? CrossAxisAlignment.start
                      : CrossAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.headlineSmall,
                      textAlign: titleAlign,
                    ),
                    Gap(24.h),
                    CustomButton(
                      isActive: false,
                      onPressed: onConfirm,
                      color: confirmButtonColor ?? AppColors.errorColor,
                      expand: true,
                      child: Text(confirmText, style: Theme.of(context).textTheme.titleSmall),
                    ),
                    Gap(12.h),
                    CustomButton(
                      borderWidth: 0.5.w,
                      onPressed: onCancel,
                      isActive: false,
                      color: AppColors.bgCardColor,
                      expand: true,
                      child: Text(cancelText, style: Theme.of(context).textTheme.titleSmall),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}
