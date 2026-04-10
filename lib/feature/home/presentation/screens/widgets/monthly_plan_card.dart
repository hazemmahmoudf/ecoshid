import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/data_constants.dart';
import '../../../../../core/routing/app_router.dart';
import '../../../../../core/widgets/custom_button.dart';
import 'plan_progress_card.dart';
import 'usage_tips_card.dart';

class MonthlyPlanCard extends StatelessWidget {
  final dynamic planLimit;

  const MonthlyPlanCard({
    super.key,
    this.planLimit,
  });

  @override
  Widget build(BuildContext context) {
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
                  'Monthly Plan – ${DataConstants.months[DateTime.now().month-1]} ${DateTime.now().year}',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.primaryTextColor
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            ),
            SizedBox(height: 32.h),
            PlanProgressCard(
              maxKwh: planLimit?.maxKwh ?? 350.0,
              currentUsage: planLimit?.currentUsage ?? 0.0,
              remainingKwh: planLimit?.remainingKwh ?? 350.0,
              usedCost: (planLimit?.maxCost ?? 0.0) - (planLimit?.remainingCost ?? 0.0),
              percentageUsed: (planLimit?.maxKwh ?? 350.0) > 0 
                ? ((planLimit?.currentUsage ?? 0.0) / (planLimit?.maxKwh ?? 350.0)) 
                : 0.0,
            ),
            SizedBox(height: 24.h),
            UsageTipsCard(
              tips: [
                'You\'ve used ${((planLimit?.maxKwh ?? 350.0) > 0 ? (((planLimit?.currentUsage ?? 0.0) / (planLimit?.maxKwh ?? 350.0)) * 100).toStringAsFixed(0) : '0')}% of your monthly limit.',
                'Keep saving to avoid extra charges.',
              ],
            ),
            SizedBox(height: 20.h),
            CustomButton(
              onPressed: () {
                context.push( AppRouter.kMainLayout ,
                  extra: {'initialIndex': 2},
                );
              },
              child: Text(
                'View Plan Details',
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }
}