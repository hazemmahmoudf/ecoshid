// ignore_for_file: deprecated_member_use
import 'package:auto_size_text/auto_size_text.dart';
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
  });

  final String iconName;
  final String label;
  final String value;
  final bool isWhiteIcon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 7.h, horizontal: 7.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(
            iconName,
            width: 30.w,
            height: 30.h,
            color: isWhiteIcon ? AppColors.secondaryColor : null,
          ),
          SizedBox(width: 8.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AutoSizeText(
                "$label:",
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 1,
                minFontSize: 10,
                overflow: TextOverflow.ellipsis,
                textScaleFactor: MediaQuery.of(context).textScaleFactor.clamp(1.0, 1.1),
              ),
              AutoSizeText(
                value,
                style: Theme.of(context).textTheme.titleMedium,
                maxLines: 2,
                minFontSize: 14,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

