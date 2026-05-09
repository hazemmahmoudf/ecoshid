import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/widgets/present_indicator.dart';

class ThisMonthUsage extends StatelessWidget {
  final dynamic planResponse;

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
    final num percentageUsed = maxKwh > 0
        ? ((currentUsage / maxKwh))
        : 0;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(10),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLineColor, width: 0.1),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 16.0,
          horizontal: 10.0,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'This Month’s Usage',
                style: Theme.of(context).textTheme.labelLarge,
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
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Text(
                      '${maxKwh.toStringAsFixed(2)} kWh',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'Cost:',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Text(
                      '${(maxCost).toStringAsFixed(2)} EGP',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ],
                ),
                PresentIndicator(
                  percent: percentageUsed.toDouble(),
                  label: 'Complete',
                  value: '${(percentageUsed*100).toStringAsFixed(0)}%',
                  radius: 80,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}