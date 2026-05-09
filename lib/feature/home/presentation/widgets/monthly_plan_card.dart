import 'package:ecoshid/core/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/data_constants.dart';
import '../../../../../core/routing/app_router.dart';
import '../../../../../core/widgets/custom_button.dart';
import 'plan_progress_card.dart';
import '../../../../core/widgets/usage_tips_card.dart';
import '../../data/models/plan_limit.dart';
import '../../data/models/plan_progress.dart';

class MonthlyPlanCard extends StatelessWidget {
  final PlanLimit? planLimit;
  final PlanProgress? planProgress;

  const MonthlyPlanCard({super.key, this.planLimit, this.planProgress});

  @override
  Widget build(BuildContext context) {
    final bool hasNoPlan = planProgress?.status == "No Plan";

    final double maxKwh = (planLimit?.maxKwh ?? 350.0).toDouble();
    final double currentUsage = (planLimit?.currentUsage ?? 0.0).toDouble();
    final double remainingKwh = (planLimit?.remainingKwh ?? 350.0).toDouble();
    final double maxCost = (planLimit?.maxCost ?? 0.0).toDouble();
    final double remainingCost = (planLimit?.remainingCost ?? 0.0).toDouble();

    final num percentageUsed = maxKwh > 0 ? ((currentUsage / maxKwh)) : 0;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(10),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLineColor, width: 0.1),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Monthly Plan – ${DataConstants.months[DateTime.now().month - 1]} ${DateTime.now().year}',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.primaryTextColor),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            ),
            SizedBox(height: hasNoPlan ? 16.h : 32.h),
            if (hasNoPlan)
              _buildNoPlanContent(context)
            else ...[
              PlanProgressCard(
                maxKwh: maxKwh,
                currentUsage: currentUsage,
                remainingKwh: remainingKwh,
                usedCost: maxCost - remainingCost,
                percentageUsed: percentageUsed,
              ),
              SizedBox(height: 24.h),
              UsageTipsCard(
                tips: [
                  'You\'ve used ${(percentageUsed * 100).toStringAsFixed(0)}% of your monthly limit.',
                  'Keep saving to avoid extra charges.',
                ],
              ),
              SizedBox(height: 20.h),
              CustomButton(
                onPressed: () {
                  context.push(AppRouter.kMainLayout, extra: {'initialIndex': 2});
                },
                child: Text('View Plan Details', style: Theme.of(context).textTheme.labelLarge),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildNoPlanContent(BuildContext context) {
    final int today = DateTime.now().day;
    final String currentMonth = DataConstants.months[DateTime.now().month - 1];

    return Column(
      children: [
        Image.asset(AppImages.plan, width: 200.w, height: 150.h),
        SizedBox(height: 12.h),
        Text(
          today <= 5 ? 'Set Your $currentMonth Plan' : 'Plan for Upcoming Months',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(color: AppColors.primaryTextColor, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Text(
            today <= 5
                ? 'It\'s not too late! You can still set your energy consumption plan for this month until the 5th.'
                : 'The deadline for $currentMonth has passed. You can still set plans for the next months to track your usage.',
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppColors.primaryTextColor.withValues(alpha: 0.7), height: 1.4),
          ),
        ),
        SizedBox(height: 24.h),
        CustomButton(
          onPressed: () {
            context.push(AppRouter.kMainLayout, extra: {'initialIndex': 2});
          },
          child: Text('Go to Plan', style: Theme.of(context).textTheme.labelLarge),
        ),
      ],
    );
  }
}
