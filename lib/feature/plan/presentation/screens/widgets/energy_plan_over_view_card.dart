// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/data_constants.dart';
import '../../../../../core/helper/functions/box_decoation.dart';
import '../../../../../core/routing/app_router.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/info_tile.dart';
import '../../../../../core/widgets/present_indicator.dart';
import '../../../../home/presentation/screens/widgets/usage_tips_card.dart';
import 'label_value_coulmn.dart';

class EnergyPlanOverviewCard extends StatelessWidget {
  final dynamic planResponse;

  const EnergyPlanOverviewCard({super.key, this.planResponse});

  @override
  Widget build(BuildContext context) {
    // Use default values when plan response is null (for Skeletonizer loading)
    final planData = planResponse?.data;
    final projection = planResponse?.projection;
    final alerts = planResponse?.alerts;

    // Default values with null safety
    final maxKwh = planData?.maxKwh ?? 350.0;
    final currentUsage = planData?.currentUsage ?? 0.0;
    final maxCost = planData?.maxCost ?? 0.0;
    final progress = planData?.progress ?? 0.0;
    final dailyAverage = projection?.dailyAverage ?? 0.0;
    final remainingKwh = (maxKwh - currentUsage).clamp(0.0, double.infinity);

    return Container(
      decoration: kBoxDecoration(
        boxShadowColor: AppColors.primaryColor.withOpacity(0.1),
        hasBoxShadow: true,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 12.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Monthly Plan – ${DataConstants.months[DateTime.now().month - 1]} ${DateTime.now().year}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.background2Color,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            Gap(24.h),

            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      InfoTile(
                        type: "",
                        label: 'Average Daily Use',
                        value: '${dailyAverage.toStringAsFixed(2)} kWh',
                        icon: AppIcons.power,
                      ),
                      Gap(14.h),
                      InfoTile(
                        type: "",
                        label: 'Estimated Cost',
                        value: '${((currentUsage / maxKwh) * maxCost).toStringAsFixed(2)} EGP',
                        icon: AppIcons.money,
                      ),
                      Gap(14.h),
                      InfoTile(
                        type: "",
                        label: 'Billing Cycle',
                        value:
                            '${DateTime.now().day - (DateTime.now().day - 1)} ${DataConstants.months[DateTime.now().month - 1]} – ${DateTime(DateTime.now().year, DateTime.now().month + 1, 0).day} ${DataConstants.months[DateTime.now().month - 1]}',
                        icon: AppIcons.timer2,
                      ),
                    ],
                  ),
                ),

                Gap(12.w),

                SizedBox(
                  width: 155.w,
                  height: 175.h,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: SizedBox(
                      width: 155,
                      height: 175,
                      child: PresentIndicator(
                        percent: (progress / 100).clamp(0.0, 1.0),
                        label: 'Complete',
                        value: '${progress.toStringAsFixed(0)}%',
                        radius: 65.r,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Gap(24.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                LabelValueColumn(
                  label: 'Limit',
                  value: '${maxKwh.toStringAsFixed(0)} kWh',
                ),
                LabelValueColumn(
                  label: 'Used',
                  value: '${currentUsage.toStringAsFixed(2)} kWh',
                ),
                LabelValueColumn(
                  label: 'Remaining',
                  value: '${remainingKwh.toStringAsFixed(2)} kWh',
                ),
              ],
            ),

            Gap(24.h),

            UsageTipsCard(
              tips: _buildDynamicTips(planData, projection, alerts),
            ),
            Gap(20.h),
            CustomButton(
              onPressed: () {
                context.push(AppRouter.kAddPlan);
              },
              child: Text(
                'Add Plan',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 12.h),
            CustomButton(
              isActive: false,
              color: AppColors.bgCardColor,
              borderWidth: 1,
              onPressed: () {
                context.push(AppRouter.kEditPlan);
              },
              child: Text(
                'Edit Plan',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build dynamic tips based on plan data and alerts
  List<String> _buildDynamicTips(
    dynamic planData,
    dynamic projection,
    dynamic alerts,
  ) {
    final List<String> tips = [];
    final progress = planData?.progress ?? 0.0;
    final maxKwh = planData?.maxKwh ?? 350.0;
    final progressPercent = progress.toStringAsFixed(0);

    // Tip 1: Based on current progress
    tips.add('You\'ve used $progressPercent% of your monthly limit.');

    // Tip 2: Based on alerts
    if (alerts?.exceedingLimit == true) {
      tips.add(
        '⚠️ Warning: You\'re exceeding your monthly limit. Reduce usage to avoid extra charges.',
      );
    } else if (alerts?.nearLimit == true) {
      tips.add(
        '⚠️ Caution: You\'re approaching your monthly limit. Monitor usages carefully.',
      );
    } else if (alerts?.completedEarly == true) {
      tips.add('✓ Great job! You completed your plan early this month.');
    } else {
      tips.add('Keep saving to avoid extra charges.');
    }

    // Tip 3: Current plan limit
    tips.add('Current Plan: (${maxKwh.toStringAsFixed(0)} kWh / month).');

    return tips;
  }
}
