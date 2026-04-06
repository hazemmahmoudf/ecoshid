// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/helper/functions/box_decoation.dart';
import '../../../../../core/widgets/info_tile.dart';
import 'performance_guage.dart';

class UsageSummary extends StatelessWidget {
  const UsageSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: kBoxDecoration(
        boxShadowColor: AppColors.primaryColor.withOpacity(0.1),
        hasBoxShadow: true,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16.0.h, horizontal: 8.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Usage Summary',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                SizedBox(height: 8.h),
                Text(
                  'Track your device’s daily performance.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            SizedBox(height: 24.h),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const PerformanceGauge(value: 25),
                SizedBox(height: 16.h),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: InfoTile(
                        label: 'Current Power',
                        value: '250W',
                        isPower: true,
                        icon: AppIcons.power_2,
                      ),
                    ),
                    Expanded(
                      child: InfoTile(
                        label: 'Current Voltage',
                        value: '250V',
                        isPower: true,
                        icon: AppIcons.power,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 18.h),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: InfoTile(
                        label: 'Usage Time Today',
                        value: '2h 30m',
                        icon: AppIcons.timer2,
                      ),
                    ),
                    Expanded(
                      child: InfoTile(
                        label: 'Estimmated Cost',
                        value: '4.75 EGP',
                        icon: AppIcons.money,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}
