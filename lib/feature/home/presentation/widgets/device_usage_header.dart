import 'package:ecoshid/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/app_colors.dart';

class DeviceUsageHeader extends StatelessWidget {
  const DeviceUsageHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Most Used Devices',
          style: Theme.of(context).textTheme.titleMedium
        ),
        InkWell(
          borderRadius: BorderRadius.circular(4.r),
          onTap: () {
            context.push(Routes.mainLayout, extra: {'initialIndex': 3});
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'See All',
                  style: Theme.of(context).textTheme.bodySmall
                ),
                SizedBox(width: 4.w),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 11.sp,
                  color: AppColors.secondaryTextColor.withValues(alpha: 0.6),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
