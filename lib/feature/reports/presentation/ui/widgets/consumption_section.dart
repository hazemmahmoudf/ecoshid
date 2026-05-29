import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/helper/functions/box_decoation.dart';
import 'custom_bar_chart.dart';
import 'date_selector.dart';

class ConsumptionSection extends StatelessWidget {
  const ConsumptionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.03), borderRadius: BorderRadius.circular(22.r)),

      child: Column(
        children: [
          /// HEADER
          Text(
            "Consumption",
            style: Theme.of(
              context,
            ).textTheme.titleMedium,
          ),

          Gap(18.h),

          /// DATE SELECTOR
          const DateSelector(),

          Gap(18.h),

          /// CHART CARD
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 18.h),
            decoration:
                kBoxDecoration(
                  boxShadowColor: AppColors.primaryColor.withValues(alpha: 0.08),
                  hasBoxShadow: true,
                  isGradient: true,
                ).copyWith(
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(color: AppColors.borderLineColor.withValues(alpha: 0.4)),
                ),

            child: const CustomBarChart(),
          ),
        ],
      ),
    );
  }
}
