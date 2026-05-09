import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/widgets/present_indicator.dart';

class PlanProgressCard extends StatelessWidget {
  final num maxKwh;
  final num currentUsage;
  final num remainingKwh;
  final num usedCost;
  final num percentageUsed;

  const PlanProgressCard({
    super.key,
    this.maxKwh = 350.0,
    this.currentUsage = 0.0,
    this.remainingKwh = 350.0,
    this.usedCost = 0.0,
    this.percentageUsed = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    final formattedLimit = maxKwh;
    final formattedUsed = currentUsage.toStringAsFixed(4);
    final formattedRemaining = remainingKwh.toStringAsFixed(4);
    final formattedCost = usedCost.toStringAsFixed(4);
    final percentageDisplay = (percentageUsed * 100).toStringAsFixed(0);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildInfo(context, 'Limit:', '$formattedLimit kWh'),
              SizedBox(height: 12.h),
              _buildInfo(context, 'Used:', '$formattedUsed kWh'),
              SizedBox(height: 4.h),
              Text(
                '$formattedCost EGP',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12.h),
              _buildInfo(context, 'Remaining:', '$formattedRemaining kWh'),
            ],
          ),
        ),

        SizedBox(width: 12.w),
        Padding(
          padding: EdgeInsets.only(right: 8.w),
          child: PresentIndicator(
            percent: percentageUsed.toDouble().clamp(0.0, 1.0),
            label: 'Complete',
            value: '$percentageDisplay%',
            radius: 70,
          ),
        ),
      ],
    );
  }

  Widget _buildInfo(BuildContext context, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        Text(value, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
