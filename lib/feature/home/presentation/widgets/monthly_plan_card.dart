import 'package:ecoshid/core/routing/routes.dart';
import 'package:ecoshid/feature/home/presentation/widgets/no_plan_card_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/data_constants.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/usage_tips_card.dart';
import '../../data/models/usage.dart';
import '../../data/models/plan_limit.dart';
import '../../data/models/plan_progress.dart';
import 'plan_progress_card.dart';

class MonthlyPlanCard extends StatelessWidget {
  final PlanLimit? planLimit;
  final PlanProgress? planProgress;
  final Usage? monthlyConsumption;

  const MonthlyPlanCard({
    super.key,
    this.planLimit,
    this.planProgress,
    this.monthlyConsumption,
  });

  @override
  Widget build(BuildContext context) {
    final hasNoPlan = planProgress?.status == "No Plan";

    final maxKwh = (planLimit?.maxKwh ?? 350).toDouble();
    final currentUsage = (planLimit?.currentUsage ?? 0).toDouble();
    final remainingKwh = (planLimit?.remainingKwh ?? 350).toDouble();
    final usedCost = (planLimit?.currentCost ?? 0).toDouble();

    final double percentage = (currentUsage / maxKwh *100).toDouble();
    final percentageUsed =percentage / 100.0;

    Map<String, String> getTips(double percentage) {
      if (percentage >= 100) return { "title": "Limit exceeded!", "body": "Please reduce your consumption immediately." };
      if (percentage >= 80) return { "title": "Approaching the limit!", "body": "Turn off unnecessary appliances." };
      if (percentage >= 50) return { "title": "Usage is on track", "body": "Keep monitoring your daily usage." };
      return { "title": "Excellent usage", "body": "Keep up the good work!" };
    }
    UsageStatus getStatus(double percentage) {
      if (percentage >= 100) return UsageStatus.danger;
      if (percentage >= 80) return UsageStatus.warning;
      if (percentage >= 50) return UsageStatus.normal;
      return UsageStatus.excellent;
    }

    final tipsData = getTips(percentage);
    final status = getStatus(percentage);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hasNoPlan)
            NoPlanCardCustom(
              currentUsage: currentUsage,
              usedCost: usedCost,
            )
          else ...[
            // HEADER
            Text(
              'Monthly Plan - ${DataConstants.months[DateTime.now().month - 1]} ${DateTime.now().year}',
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 13.sp
              )
            ),

            SizedBox(height: 14.h),

            // PROGRESS
            PlanProgressCard(
              maxKwh: maxKwh,
              currentUsage: currentUsage,
              remainingKwh: remainingKwh,
              usedCost: usedCost,
              percentageUsed: percentageUsed,
            ),

            // TIPS
            UsageTipsCard(
              tips: [tipsData["title"]!, tipsData["body"]!], status: status,
            ),

            CustomButton(
              onPressed: () {
                context.push(
                  Routes.mainLayout,
                  extra: {'initialIndex': 2},
                );
              },
              child: Text(
                'View Details',
                style: Theme.of(context).textTheme.labelMedium
              ),
            ),
          ],
        ],
      ),
    );
  }
}
