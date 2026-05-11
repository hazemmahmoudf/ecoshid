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
            if (hasNoPlan)
              _buildNoPlanContent(context)
            else ...[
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
              SizedBox(height: 32.h),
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
    return Column(
      children: [
        Image.asset(AppImages.plan, width: 250.w, height: 250.h),
        SizedBox(height: 20.h),
        Text(
          "NO Plan Added",
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(color: AppColors.primaryTextColor, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8.h),
      ],
    );
  }
}
