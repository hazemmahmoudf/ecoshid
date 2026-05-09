import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../../../../core/constants/app_colors.dart';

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
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.background2Color),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Gap(6.h),
        Text(
          consumption,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: isOn ? AppColors.secondaryColorLight : AppColors.background2Color,
            fontWeight: isOn ? FontWeight.bold : FontWeight.normal,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (forHome) ...[
          const Gap(4),
          Text(location, style: Theme.of(context).textTheme.bodyMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ],
    );
  }
}
