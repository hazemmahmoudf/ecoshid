import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../home/presentation/screens/widgets/present_indicator.dart';

class ThisMonthUsage extends StatelessWidget {
  const ThisMonthUsage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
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
                      'Power Used:',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Text(
                      '350 kWh',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'Cost:',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Text(
                      '750 EGP',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ],
                ),
                const PresentIndicator(
                  percent: 0.3,
                  label: 'Complete',
                  value: '70 %',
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
