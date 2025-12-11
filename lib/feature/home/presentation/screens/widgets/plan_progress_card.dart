import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/app_theme.dart';
import 'present_indicator.dart';

class PlanProgressCard extends StatelessWidget {
  const PlanProgressCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Limit:',
              style: AppTheme.darkTheme.textTheme.bodyMedium,
            ),
            Text(
              '350 kWh',
              style: AppTheme.darkTheme.textTheme.headlineMedium,
            ),
            SizedBox(height: 16.h),
            Text(
              'Used:',
              style: AppTheme.darkTheme.textTheme.bodyMedium,
            ),
            Text(
              '245 kWh',
              style: AppTheme.darkTheme.textTheme.headlineMedium,
            ),
            SizedBox(height: 16.h),
            Text(
              'Remaining:',
              style: AppTheme.darkTheme.textTheme.bodyMedium,
            ),
            Text(
              '145 kWh',
              style: AppTheme.darkTheme.textTheme.headlineMedium,
            ),
          ],
        ),
        SizedBox(width: 50.w),
        PresentIndicator(percent: 0.3, label: 'Complete', value: '70%',),
      ],
    );
  }
}
