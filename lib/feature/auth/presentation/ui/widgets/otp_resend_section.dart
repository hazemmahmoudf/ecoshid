import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/widgets/count_down_timer_text.dart';
import '../../../logic/forget_password_cubit/forget_password_cubit.dart';
import '../../../logic/forget_password_cubit/forget_password_state.dart';
 
class OtpResendSection extends StatefulWidget {
  final String email;
  final VoidCallback onResend;

  const OtpResendSection({
    super.key,
    required this.email,
    required this.onResend,
  });

  @override
  State<OtpResendSection> createState() => _OtpResendSectionState();
}

class _OtpResendSectionState extends State<OtpResendSection> {
  Key timerKey = UniqueKey();

  void onResendPressed() {
    context.read<ForgetPasswordCubit>().forgetPassword(email: widget.email);
    widget.onResend();
    setState(() {
      timerKey = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ForgetPasswordCubit, ForgetPasswordState>(
      builder: (context, state) {
        final String? errorMessage = state.maybeWhen(
          error: (msg) => msg,
          orElse: () => null,
        );

        return Column(
          children: [
            if (errorMessage != null) ...[
              Text(
                errorMessage,
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Colors.red),
              ),
              Gap(8.h),
            ],

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Reset code in ",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.primaryTextColor,
                  ),
                ),
                CountdownTimerText(key: timerKey, totalMinutes: 10),
              ],
            ),
            Gap(8.h),

            GestureDetector(
              onTap: onResendPressed,
              child: Text(
                "Resend code",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.primaryColor,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.primaryColor,
                ),
              ),
            ),
            Gap(40.h),
          ],
        );
      },
    );
  }
}
