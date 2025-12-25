import 'package:ecoshid/feature/reports/presentation/ui/widgets/percent_circle_indicator.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/period_selector.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/stat_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';

class ReportSummaryCard extends StatelessWidget {
  const ReportSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(10),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLineColor, width: 0.1),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16.0.h, horizontal: 16.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Gap(10.h),
                PercentCircleIndicator(precent: 70),
                Gap(20.h),
                Text(
                  "You’ve used 70% of your monthly plan.",
                  style: Theme.of(
                    context,
                  ).textTheme.headlineMedium?.copyWith(fontSize: 14.sp),
                ),
                Gap(19.h),
                Row(
                  children: [
                    StatCard(label: "Total Cost :  ", value: "43.75 EGP", iconPath: AppIcons.power),
                    Spacer(),
                    StatCard(label: "Total Consumption : ", value: "254 KWh", iconPath: AppIcons.power),
                  ],
                ),
                Gap(16.h),
                PeriodSelector()
              ],
            ),
          ],
        ),
      ),
    );
  }
}
