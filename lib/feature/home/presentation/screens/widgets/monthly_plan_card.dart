import 'package:auto_size_text/auto_size_text.dart';
  
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
 
import '../../../../../core/routing/app_router.dart';
import '../../../../../core/widgets/custom_button.dart';
import 'plan_progress_card.dart';
import 'usage_tips_card.dart';

class MonthlyPlanCard extends StatelessWidget {
  const MonthlyPlanCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
                AutoSizeText(
                  'Monthly Plan – september 2025 ',
                  style: Theme.of(context).textTheme.titleMedium,
                  minFontSize: 10,
                  maxFontSize: 15,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                // SizedBox(width: 8.w),
                SvgPicture.asset(AppIcons.arrowDown, width: 20.w, height: 20.h),
              ],
            ),
            SizedBox(height: 32.h),
            const PlanProgressCard(),
            SizedBox(height: 24.h),
            const UsageTipsCard(
              tips: [
                'You’ve used 70% of your monthly limit.',
                'Keep saving to avoid extra charges.',
              ],
            ),
            SizedBox(height: 32.h),
            CustomButton(
              onPressed: () {
                context.go( AppRouter.kMainLayout ,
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
