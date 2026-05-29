import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/widgets/present_indicator.dart';

class PlanProgressCard extends StatelessWidget {
  final num maxKwh;
  final num currentUsage;
  final num remainingKwh;
  final num usedCost;
  final num percentageUsed;

  const PlanProgressCard({
    super.key,
    this.maxKwh = 0.0,
    this.currentUsage = 0.0,
    this.remainingKwh = 0.0,
    this.usedCost = 0.0,
    this.percentageUsed = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    final formattedLimit = maxKwh.toStringAsFixed(0);
    final formattedUsed = currentUsage.toStringAsFixed(2);
    final formattedRemaining = remainingKwh.toStringAsFixed(2);
    final formattedCost = usedCost.toStringAsFixed(2);

    final percentageDisplay = (percentageUsed * 100).toStringAsFixed(0);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 10.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildInfo(context, label: 'Limit', value: '$formattedLimit kWh'),

                SizedBox(height: 12.h),

                _buildInfo(
                  context,
                  label: 'Used',
                  value: '$formattedUsed kWh',
                  subValue: '$formattedCost EGP',
                  isHighlighted: true,
                ),

                SizedBox(height: 12.h),

                _buildInfo(context, label: 'Remaining', value: '$formattedRemaining kWh'),
              ],
            ),
          ),

          SizedBox(width: 12.w),

          PresentIndicator(
            percent: percentageUsed.toDouble().clamp(0.0, 1.0),

            label: 'Used',
            value: '$percentageDisplay%',
          ),
        ],
      ),
    );
  }

  Widget _buildInfo(
    BuildContext context, {
    required String label,
    required String value,
    String? subValue,
    bool isHighlighted = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),

        SizedBox(height: 2.h),

        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontSize:14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryTextColor,
          ),
        ),

        if (subValue != null) ...[
          SizedBox(height: 2.h),

          Text(
            subValue,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize:13.sp,
              color: AppColors.background2Color,
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
          ),
        ],
      ],
    );
  }
}
