import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LabelValueColumn extends StatelessWidget {
  const LabelValueColumn({required this.label, required this.value, super.key});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text('$label:', style: Theme.of(context).textTheme.bodyLarge),
        SizedBox(height: 6.h,),
        Text(value, style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontSize: 18)),
      ],
    );
  }
}
