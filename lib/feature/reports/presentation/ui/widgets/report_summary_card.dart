import 'package:auto_size_text/auto_size_text.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/animated_semi_circle.dart';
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
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 16.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLineColor, width: 0.2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Gap(10.h),
              Stack(
                alignment: AlignmentGeometry.bottomCenter,
                children: [
                  const AnimatedSemiCircle(percentage: 70, segments: 20),
                  Positioned(
                    bottom: 0,
                    child: SizedBox(
                      width: 80,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AutoSizeText(
                            'Complete',
                            style: Theme.of(context).textTheme.bodySmall,
                            minFontSize: 1,
                            maxFontSize: 15,
                            maxLines: 1,
                          ),
                          AutoSizeText(
                            '${70}%',
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                            minFontSize: 1,
                            maxFontSize: 13,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Gap(20.h),
              AutoSizeText(
                "You’ve used 70% of your monthly plan.",
                style: Theme.of(
                  context,
                ).textTheme.headlineMedium?.copyWith(fontSize: 14),
                minFontSize: 5,
                maxLines: 1,
              ),
              Gap(19.h),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  StatCard(
                    label: "Total Cost :  ",
                    value: "43.75 EGP",
                    iconPath: AppIcons.power,
                  ),
                  Spacer(),
                  StatCard(
                    label: "Total Consumption : ",
                    value: "254 KWh",
                    iconPath: AppIcons.power,
                  ),
                ],
              ),
              Gap(16.h),
              const PeriodSelector(),
            ],
          ),
        ],
      ),
    );
  }
}
