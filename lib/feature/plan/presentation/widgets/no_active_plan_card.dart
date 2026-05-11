import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../core/constants/app_colors.dart';

class NoActivePlanCard extends StatelessWidget {
  const NoActivePlanCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
      decoration: BoxDecoration(color: Colors.white.withAlpha(8), borderRadius: BorderRadius.circular(16.r)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'No active plan',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith( fontWeight: FontWeight.bold),
                ),
                Gap(6.h),
                Text(
                  'Set your monthly energy plan to start tracking your usage.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Gap(5),
          Icon(Icons.analytics_outlined, color: AppColors.primaryColor, size: 100.r),
        ],
      ),
    );
  }
}
