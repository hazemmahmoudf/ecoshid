import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/constants/app_images.dart';
 
class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;


  const AuthHeader({super.key, required this.title, required this.subtitle,});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(32.h),
        Image.asset(AppImages.logo, width: 120.w),
        Text(
          title,
          style: Theme.of(context).textTheme.headlineLarge,
        ),

        const Gap(8),
        Text(
          subtitle,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(fontSize: 12.sp),
        ),
      ],
    );
  }
}
