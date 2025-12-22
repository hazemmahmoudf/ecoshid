// ignore_for_file: deprecated_member_use, avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../../../core/constants/app_colors.dart';
 
class OtpCodeField extends StatelessWidget {
  const OtpCodeField({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(24.h),
        Padding(
          padding:  EdgeInsets.symmetric(horizontal: 35.w),
          child: PinCodeTextField(
            autoFocus: false,
            appContext: context,
            length: 4,
            animationType: AnimationType.scale,
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(16.r),
              fieldHeight: 50.h,
              fieldWidth: 50.w,
              borderWidth: 1,
              inactiveColor:AppColors.lineColor,
              activeColor: AppColors.primaryColor,
              selectedColor: AppColors.primaryColor,

              inactiveFillColor: AppColors.background2Color,
              activeFillColor: Colors.white.withOpacity(0.16),
              selectedFillColor: AppColors.primaryColor.withOpacity(0.25),
            ),
            cursorColor: AppColors.primaryColor,
            cursorHeight: 20.h,
            enableActiveFill: false,
            animationDuration: const Duration(milliseconds: 300),
            backgroundColor: Colors.transparent,
            textStyle: Theme.of(context).textTheme.labelLarge,
            // hapticFeedbackType: HapticFeedbackType.mediumImpact,
            onCompleted: (v) {
              print("تم إدخال الكود: $v");
              // هنا روح للشاشة الجاية
            },
            onChanged: (value) {},
          ),
        ),
        Gap(24.h),
      ],
    );
  }
}
