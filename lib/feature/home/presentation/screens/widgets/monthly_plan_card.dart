import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/theme/app_theme.dart';
import 'plan_progress_card.dart';

class MonthlyPlanCard extends StatelessWidget {
  const MonthlyPlanCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 420.h,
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
                  'Monthly Plan – september 2025',
                  style: AppTheme.darkTheme.textTheme.labelMedium,
                ),
                SizedBox(width: 8.w),
                SvgPicture.asset(AppIcons.arrowDown, width: 20.w, height: 20.h),
              ],
            ),
            SizedBox(height: 32.h),
            PlanProgressCard(),
            SizedBox(height: 24.h),
            Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'You’ve used 70% of your monthly limit.',
                    style: AppTheme.darkTheme.textTheme.bodySmall,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Keep saving to avoid extra charges.',
                    style: AppTheme.darkTheme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

