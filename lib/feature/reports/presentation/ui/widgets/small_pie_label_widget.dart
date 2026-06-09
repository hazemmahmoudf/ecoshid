import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_font_weight.dart';

class SmallPieLabelWidget extends StatelessWidget {
  final int percent;
  final String title;
  final Color color;
  const SmallPieLabelWidget({super.key, required this.percent, required this.title, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(backgroundColor: color, radius: 5.r),
        Gap(5.w),
        Expanded(
          child: Text(
            "$title $percent%",
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: AppFontWeight.regular,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}
