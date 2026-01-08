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
    return         Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w,vertical: 16.h),
      decoration: BoxDecoration(
    color: Colors.white.withAlpha(10),
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: AppColors.borderLineColor, width: 0.1),
    ),
      child:Column(
        children: [
          Text("Consumption",style: Theme.of(context).textTheme.headlineMedium,
          ),
          Gap(16.h),
          const DateSelector(),
          Gap(16.h),
          Container(
            padding: const EdgeInsets.all(25),
            decoration: kBoxDecoration(
                boxShadowColor: AppColors.primaryColor.withValues(alpha: 0.1),
                hasBoxShadow: true,
                isGradient: true
            ).copyWith(
              border: Border.all(
                color: AppColors.borderLineColor
              )
            ),
            child: const CustomBarChart(),
          )
        ],
      ) ,
    );
  }
}
