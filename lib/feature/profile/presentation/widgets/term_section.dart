import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TermsSection extends StatelessWidget {
  final String title;
  final String description;

  const TermsSection({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineMedium),
        SizedBox(height: 8.h),
        Text(
          description,
          softWrap: true,
          overflow: TextOverflow.visible,
          textAlign: TextAlign.start,

          style: Theme.of(context).textTheme.labelMedium!.copyWith(
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
