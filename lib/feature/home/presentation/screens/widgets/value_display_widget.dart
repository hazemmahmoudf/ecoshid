// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/constants/app_colors.dart';

class ValueDisplayWidget extends StatelessWidget {
  const ValueDisplayWidget({
    super.key,
    required this.iconName,
    required this.label,
    required this.value,
    this.isWhiteIcon = false,
    this.isConsumption = false,
    this.consumption = '',
  });

  final String iconName;
  final String label;
  final String value;
  final bool isWhiteIcon;
  final bool isConsumption;
  final String consumption;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          iconName,
          width: 35.w,
          height: 35.h,
          color: isWhiteIcon ? AppColors.secondaryColor : null,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "$label:",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 12.sp
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 4.h),
              Text(
                value,
                style: Theme.of(context).textTheme.titleMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (isConsumption == true)
               ...[
    SizedBox(height: 4.h),
    Text(
      consumption,
      style: Theme.of(context).textTheme.titleMedium,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    ),
  ],
            ],
          ),
        ),
      ],
    );
  }
}