// ignore_for_file: deprecated_member_use, avoid_print

import 'package:ecoshid/feature/auth/presentation/cubit/otp_form/otp_form_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../../../core/constants/app_colors.dart';

class OtpCodeField extends StatelessWidget {
    final TextEditingController controller;

  const OtpCodeField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(24.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 35.w),
          child: PinCodeTextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: false,
              signed: false,
            ),
            autoFocus: true,
            appContext: context,
            length: 4,
            animationType: AnimationType.scale,
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(12.r),
              fieldHeight: 55.h,
              fieldWidth: 55.w,
              borderWidth: 1.5,
              inactiveColor: AppColors.borderLineColor.withOpacity(0.5),
              activeColor: AppColors.primaryColor,
              selectedColor: AppColors.primaryColor,
              inactiveFillColor: AppColors.bgCardColor.withOpacity(0.6),
              activeFillColor: AppColors.bgCardColor,
              selectedFillColor: AppColors.bgCardColor.withOpacity(0.8),
              errorBorderColor: AppColors.errorColor,
            ),
            cursorColor: AppColors.primaryColor,
            cursorHeight: 24.h,
            enableActiveFill: true,
            animationDuration: const Duration(milliseconds: 300),
            backgroundColor: Colors.transparent,
            textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            onChanged: (value) {
              context.read<OtpFormCubit>().updateOtp(value);
            },
          ),
        ),

        BlocBuilder<OtpFormCubit, OtpFormState>(
          builder: (context, state) {
            String? errorMessage;

            if (state is OtpFormVerificationState && state.message.isNotEmpty) {
              errorMessage = state.message;
            }

            final bool hasError = errorMessage != null;
            return AnimatedOpacity(
              opacity: hasError ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 300),
              child: AnimatedSlide(
                offset: hasError ? Offset.zero : const Offset(0, -0.5),
                duration: const Duration(milliseconds: 300),
                child: hasError
                    ? Padding(
                        padding: EdgeInsets.only(top: 16.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              color: AppColors.errorColor,
                              size: 20.sp,
                            ),
                            Gap(8.w),
                            Text(
                              errorMessage,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: AppColors.errorColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ],
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            );
          },
        ),
        Gap(24.h),
      ],
    );
  }
}
