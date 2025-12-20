import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/helper/functions/box_decoation.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../home/presentation/screens/widgets/icon_widget.dart';

class TipsWidget extends StatelessWidget {
  const TipsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 18.h),
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
      decoration: kBoxDecoration(
        hasBoxShadow: false,
        backgroundColor: AppColors.bgCardColor,
      ),
      child: Row(
        children: [
          IconWidget(
            bgColor: AppColors.secondaryColorLight,
            icon: AppIcons.lamp,
            borderRadius: 100.r,
            padding: 14,
            width: 40.w,
            height: 20.h,
            isDevice: false,
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              'Ai Tip: Turning off unused devices can help reduce your total energy cost.',
              style: AppTheme.darkTheme.textTheme.bodySmall,
              //overflow: TextOverflow.ellipsis,
              //maxLines: 2,
              softWrap: true,
            ),
          ),
        ],
      ),
    );
  }
}
