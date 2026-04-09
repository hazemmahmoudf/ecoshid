import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class PresentIndicator extends StatelessWidget {
  const PresentIndicator({
    super.key,
    required this.percent,
    required this.label,
    required this.value,
    this.radius = 80.0,
  });

  final double percent;
  final String label;
  final String value;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: radius.r,
      lineWidth: 15.0.w,
      percent: percent.clamp(0.0, 1.0),
      animation: true,
      animationDuration: 1500,
      animateFromLastPercent: true,
      circularStrokeCap: CircularStrokeCap.round,
      backgroundColor: Colors.white,
      linearGradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [AppColors.kColor, AppColors.primaryColor],
      ),
      center: Padding(
        padding: EdgeInsets.all(12.r),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.secondaryTextColor,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                value,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.primaryTextColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
