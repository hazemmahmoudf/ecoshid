import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
            AutoSizeText(
              'Limit:',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            AutoSizeText(
              '350 kWh',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: 16.h),
            AutoSizeText(
              'Used:',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            AutoSizeText(
              '245 kWh',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: 16.h),
            AutoSizeText(
              'Remaining:',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            AutoSizeText(
              '145 kWh',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
        const Spacer(),
        const PresentIndicator(percent: 0.7, label: 'Complete', value: '70%',),
      ],
    );
  }
}
