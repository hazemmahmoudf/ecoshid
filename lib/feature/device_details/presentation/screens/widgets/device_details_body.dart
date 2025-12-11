// ignore_for_file: deprecated_member_use

import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/theme/app_theme.dart';
import 'package:ecoshid/feature/all_devices/presentation/screens/widgets/custom_app_bar.dart';
import 'package:ecoshid/feature/home/presentation/screens/widgets/icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeviceDetailsBody extends StatelessWidget {
  const DeviceDetailsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(label: 'Smart Light'),
        SizedBox(height: 32.h),
        CardDetails(),
        SizedBox(height: 24.h),


      ],
    );
  }
}

class CardDetails extends StatelessWidget {
  const CardDetails({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.labelsColor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.01),
            blurRadius: 12.r,
            offset: Offset(0, 10.h),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconWidget(
                  isActive: true,
                  icon: AppIcons.tvNews,
                  borderRadius: 50.r,
                  width: 38.w,
                  height: 38.h,
                  iconColor: AppColors.kColor,
                ),
                SizedBox(width: 18.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Living Room',
                      style: AppTheme.darkTheme.textTheme.bodyMedium!
                          .copyWith(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Device is On',
                      style: AppTheme.darkTheme.textTheme.bodyMedium!
                          .copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.secondaryColor,
                          ),
                    ),
                  ],
                ),
              ],
            ),
            IconWidget(
              isActive: false,
              icon: AppIcons.bluetooth,
              borderRadius: 50.r,
              width: 38.w,
              height: 38.h,
            ),
          ],
        ),
      ),
    );
  }
}
