// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';
import '../../../../../core/theme/app_theme.dart';

class PresentIndicator extends StatelessWidget {
  const PresentIndicator({
    super.key,
    required this.percent,
    required this.label,
    required this.value,
    this.radius = 95.0,
  });
  final double percent;
  final String label;
  final String value;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: radius,
      lineWidth: 20.0,
      percent: percent,
      circularStrokeCap: CircularStrokeCap.round,
      backgroundColor: Colors.white,
      progressColor: Colors.green,
      center: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$label:',
            style: AppTheme.darkTheme.textTheme.bodyMedium!.copyWith(
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.greenAccent.withOpacity(0.7), // لون التوهج
                  blurRadius: 8.r, // مدى الانتشار
                  offset: Offset(0, 0), // بدون إزاحة
                ),
              ],
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            value,
            style: AppTheme.darkTheme.textTheme.headlineMedium!.copyWith(
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.greenAccent.withOpacity(0.7), // لون التوهج
                  blurRadius: 8, // مدى الانتشار
                  offset: Offset(0, 0), // بدون إزاحة
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
