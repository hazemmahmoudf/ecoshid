import 'package:ecoshid/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';

class NoPlanCardCustom extends StatelessWidget {
  const NoPlanCardCustom({super.key, required this.currentUsage, required this.usedCost});
  final double currentUsage;
  final double usedCost;


  @override
  Widget build(BuildContext context) {
    return  Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Gap(10.h),
        Container(
          padding: EdgeInsets.all(18.r),
          decoration: BoxDecoration(
            color: AppColors.primaryColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Icon(Icons.insights_rounded, color: AppColors.primaryColor, size: 40.sp),
        ),
        Gap(20.h),
        Text(
          "Ready to Save Energy?",
          style: Theme.of(context).textTheme.titleMedium),
        SizedBox(height: 8.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Text(
            "Set a monthly target to visualize your usage and start saving on your bills today.",
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall
          ),
        ),
        SizedBox(height: 24.h),
        Container(
          padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
          ),
          child: Row(
            children: [
              _buildSimpleStat(
                  context,
                  label: 'Today\'s Usage',
                  value: '${currentUsage.toStringAsFixed(1)} kWh',
                  icon: Icons.bolt_rounded
              ),
              Container(width: 1.w, height: 30.h, color: Colors.white.withValues(alpha: 0.1)),
              _buildSimpleStat(
                  context,
                  label: 'Estimated Cost',
                  value: '${usedCost.toStringAsFixed(1)} EGP',
                  icon: Icons.payments_outlined,
              ),
            ],
          ),
        ),
        SizedBox(height: 20.h),
        CustomButton(
          onPressed: () {
            context.push(
              Routes.mainLayout,
              extra: {'initialIndex': 2},
            );
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_chart_rounded, size: 18.sp, color: AppColors.primaryTextColor),
              SizedBox(width: 8.w),
              Text(
                'Set My Monthly Goal',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

Widget _buildSimpleStat(
    BuildContext context, {
      required String label,
      required String value,
      required IconData icon,
    }) {
  return Expanded(
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 14.sp, color:  AppColors.secondaryTextColor),
            SizedBox(width: 4.w),
            Text(
              label,
              style: TextStyle(
                fontSize:10.sp,
                color: AppColors.secondaryTextColor,
              ),
            ),
          ],
        ),
        SizedBox(height: 4.h),
        Text(
          value,
          style:Theme.of(context).textTheme.titleMedium
        ),
      ],
    ),
  );
}


