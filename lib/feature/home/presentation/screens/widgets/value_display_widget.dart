// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_theme.dart';

class ValueDisplayWidget extends StatelessWidget {
  const ValueDisplayWidget({
    super.key,
    required this.iconName,
    required this.label,
    required this.value,
    this.isWhiteIcon = false,
  });

  final String iconName;
  final String label;
  final String value;
  final bool isWhiteIcon;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(
          iconName,
          width: 35.w,
          height: 35.h,
          color: isWhiteIcon ? AppColors.secondaryColor : null,
        ),

        SizedBox(width: 6),

        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("$label:", style: AppTheme.darkTheme.textTheme.bodySmall),
            Text(value, style: AppTheme.darkTheme.textTheme.headlineMedium),
          ],
        ),
      ],
    );
  }
}
