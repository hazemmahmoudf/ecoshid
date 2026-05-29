import 'package:ecoshid/feature/reports/data/models/month_usage_response.dart';
import 'package:ecoshid/feature/reports/logic/month_usage/month_usage_cubit.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/animated_semi_circle.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/period_selector.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/stat_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../logic/month_usage/month_usage_state.dart';

class ReportSummaryCard extends StatelessWidget {
  const ReportSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MonthUsageCubit, MonthUsageState>(
      builder: (context, state) {
        return state.maybeWhen(
          success: (response) => _reportSummaryCardCustom(context, data: response.data),
          error: (error) {
            if (error.code == 404 || (error.message?.toLowerCase().contains('plan') ?? false)) {
              return _reportSummaryCardCustom(context, isNoPlan: true);
            }
            return _reportSummaryCardCustom(context, errorMessage: error.message);
          },
          orElse: () => Skeletonizer(enabled: true, child: _reportSummaryCardCustom(context)),
        );
      },
    );
  }
}

Widget _reportSummaryCardCustom(
  BuildContext context, {
  MonthUsageData? data,
  bool isNoPlan = false,
  String? errorMessage,
}) {
  final percentage = data?.usagePercent ?? 0.0;
  final cost = data?.cost ?? 0.0;
  final consumption = data?.consumedKwh ?? 0.0;

  return Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 18.h),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(22.r),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Colors.white.withValues(alpha: 0.045), Colors.white.withValues(alpha: 0.015)],
      ),
      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 18, offset: const Offset(0, 10))],
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (errorMessage != null)
          _buildErrorContent(context, errorMessage)
        else if (isNoPlan)
          _buildNoPlanContent(context)
        else ...[
          _buildMainContent(context, percentage),
          Gap(15.h),
          Text(
            "You've consumed ${percentage.toStringAsFixed(1)}% of your monthly electricity plan.",
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize:11.sp),
          ),
          Gap(10.h),
          Row(
            children: [
              Expanded(
                child: StatCard(label: "Total Cost", value: "${cost.toStringAsFixed(2)} EGP", iconPath: AppIcons.power),
              ),
              Gap(12.w),
              Expanded(
                child: StatCard(
                  label: "Consumption",
                  value: "${consumption.toStringAsFixed(1)} kWh",
                  iconPath: AppIcons.power,
                ),
              ),
            ],
          ),
        ],
        Gap(18.h),
        const PeriodSelector(),
      ],
    ),
  );
}

Widget _buildMainContent(BuildContext context, double percentage) {
  return Stack(
    alignment: Alignment.bottomCenter,
    children: [
      AnimatedSemiCircle(percentage: percentage, segments: 20, size: Size(170.w, 85.h)),
      Positioned(
        bottom: 2.h,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Complete',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 11.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.secondaryTextColor,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              '${percentage.toStringAsFixed(0)}%',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryTextColor,
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

Widget _buildNoPlanContent(BuildContext context) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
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
        "Start Your Savings Journey",
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.primaryTextColor,
        ),
      ),
      Gap(10.h),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Text(
          "Set a goal for this month to visualize your energy performance and stay within your budget.",
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.secondaryTextColor.withValues(alpha: 0.9),
            height: 1.5,
          ),
        ),
      ),
    ],
  );
}

Widget _buildErrorContent(BuildContext context, String message) {
  return Column(
    children: [
      Gap(20.h),
      Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(color: Colors.orangeAccent.withValues(alpha: 0.1), shape: BoxShape.circle),
        child: Icon(Icons.info_outline_rounded, color: Colors.orangeAccent, size: 30.sp),
      ),
      Gap(15.h),
      Text(
        "Something went wrong",
        style: Theme.of(
          context,
        ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600, color: AppColors.primaryTextColor),
      ),
      Gap(8.h),
      Text(
        message,
        textAlign: TextAlign.center,
        style: TextStyle(color: AppColors.secondaryTextColor, fontSize: 12.sp),
      ),
      Gap(20.h),
    ],
  );
}
