import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../../../../core/constants/app_colors.dart';

class PercentCircleIndicator extends StatelessWidget {
  final int precent;
  const PercentCircleIndicator({super.key, required this.precent});

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: 70.r,
      percent: precent/100,
      lineWidth: 30,
      backgroundColor: AppColors.background2Color,
      circularStrokeCap: CircularStrokeCap.round,
      linearGradient: LinearGradient(
        colors: [AppColors.kColor, AppColors.primaryColor],
      ),
      center: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Complete",
            style: Theme.of(context).textTheme.bodySmall,
          ),
          Text(
            "$precent%",
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
