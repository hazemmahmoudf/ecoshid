import 'package:ecoshid/core/constants/data_constants.dart';
import 'package:ecoshid/feature/plan/data/models/current_plan_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/widgets/present_indicator.dart';
import '../../../../core/constants/app_colors.dart';

class ThisMonthUsage extends StatelessWidget {
  final CurrentPlanResponse? planResponse;

  const ThisMonthUsage({
    super.key,
    this.planResponse,
  });

  @override
  Widget build(BuildContext context) {
    // Use dynamic values from planResponse or defaults
    final planData = planResponse?.data;
    final maxKwh = planData?.maxKwh ?? 350.0;
    final maxCost = planData?.maxCost ?? 750.0;
    final currentUsage = planData?.currentUsage ?? 0.0;
    final double percentageUsed = maxKwh == 0
        ? 0.0
        : (currentUsage / maxKwh).clamp(0.0, 1.0);
    final percentText = (percentageUsed * 100).toStringAsFixed(0);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.white.withValues(alpha: 0.045), Colors.white.withValues(alpha: 0.015)],
        ),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 18, offset: const Offset(0, 10))],
      ),
      child: Padding(
        padding:  EdgeInsets.symmetric(
          vertical: 16.0.h,
          horizontal: 10.0.w,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'This Month’s Usage',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.background2Color,
                  fontWeight: FontWeight.w500,
                  fontSize: 13.sp,
                ),
              ),
            ),
            SizedBox(height: 18.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Text(
                      'Power Limit:',
                      style: Theme.of(context).textTheme.bodySmall
                    ),
                    Text(
                      '${DataConstants.formatDouble(maxKwh)} kWh',
                      style: Theme.of(context).textTheme.titleSmall
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      'Max Cost:',
                      style: Theme.of(context).textTheme.bodySmall
                    ),
                    Text(
                      '${DataConstants.formatDouble(maxCost)} EGP',
                      style: Theme.of(context).textTheme.titleSmall      ),
                  ],
                ),
                PresentIndicator(
                  percent: percentageUsed.toDouble(),
                  label: 'Complete',
                  value: '$percentText%',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}