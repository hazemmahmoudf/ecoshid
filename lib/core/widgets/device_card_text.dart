import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';

class DeviceCardText extends StatelessWidget {
  const DeviceCardText({
    super.key,
    required this.title,
    required this.consumption,
    required this.location,
    required this.isOn,
    this.forHome = false,
  });

  final String title;
  final String consumption;
  final String location;
  final bool isOn;
  final bool forHome;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min, // 👈 مهم جدًا
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: AppColors.background2Color),
        ),

        SizedBox(height: 2.h),

        Text(
          consumption,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: isOn
                ? AppColors.secondaryColorLight
                : AppColors.background2Color,
            fontWeight:
            isOn ? FontWeight.bold : FontWeight.normal,
          ),
        ),

        if (forHome) ...[
          SizedBox(height: 2.h),
          Text(
            location,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ],
    );
  }
}