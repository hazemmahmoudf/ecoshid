import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_colors.dart';
 
class OtpResendSection extends StatelessWidget {
  const OtpResendSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Reset code in ",style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.primaryTextColor
            ),),
            Text("00:38",style: Theme.of(context).textTheme.bodySmall,)
          ],
        ),
        Gap(8.h),
        Center(
          child: Text("Resend code ",style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.primaryColor,
              decoration: TextDecoration.underline,
              decorationColor: AppColors.primaryColor
          ),),
        ),
        Gap(40.h),
      ],
    );
  }
}
