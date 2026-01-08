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
        Gap(16.h),
        Image.asset(AppImages.logo, height: 70.h),
        Text(
          title,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const Gap(4),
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
