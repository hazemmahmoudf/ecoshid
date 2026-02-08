// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/helper/functions/box_decoation.dart';
import '../../../../../core/widgets/info_tile.dart';
import '../../../../home/presentation/screens/widgets/present_indicator.dart';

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
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            SizedBox(height: 32.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const InfoTile(
                      label: 'Current Power',
                      value: '250W',
                      isPower: true,
                      icon: AppIcons.power,
                    ),
                    SizedBox(height: 16.h),
                    const InfoTile(
                      label: 'Usage Time Today',
                      value: '2h 30m',
                      icon: AppIcons.timer2,
                    ),
                    SizedBox(height: 16.h),
                    const InfoTile(
                      label: 'Estimmated Cost',
                      value: '4.75 EGP',
                      icon: AppIcons.money,
                    ),
                  ],
                ),

                const Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: PresentIndicator(
                      percent: 0.7,
                      label: 'Complete',
                      value: '70 %',
                      radius: 80,
                    ),
                  ),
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
