import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';


class LabelValueColumn extends StatelessWidget {
  const LabelValueColumn({required this.label, required this.value, super.key});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text('$label:', style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: AppColors.background2Color,
          fontSize: 12.sp,
        )),
        SizedBox(height: 6.h,),
        Text(value, style: Theme.of(context).textTheme.titleMedium),
        Text('kWh', style: Theme.of(context).textTheme.titleMedium),

      ],
    );
  }
}