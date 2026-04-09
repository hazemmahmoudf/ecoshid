import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/widgets/present_indicator.dart';

class PlanProgressCard extends StatelessWidget {
  const PlanProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildInfo(context, 'Limit:', '350 kWh'),
              SizedBox(height: 12.h),
              _buildInfo(context, 'Used:', '245 kWh'),
              SizedBox(height: 4.h),
              Text('335 EGP', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              SizedBox(height: 12.h),
              _buildInfo(context, 'Remaining:', '145 kWh'),
            ],
          ),
        ),

        SizedBox(width: 12.w),
        Padding(
          padding: EdgeInsets.only(right: 8.w),
          child: PresentIndicator(
            percent: 0.7,
            label: 'Complete',
            value: '70%',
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