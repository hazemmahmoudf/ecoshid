// ignore_for_file: deprecated_member_use
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/helper/functions/box_decoation.dart';
 
class TipsWidget extends StatelessWidget {
  const TipsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 18.h),
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 6.h),
      decoration: kBoxDecoration(
        hasBoxShadow: false,
        backgroundColor: AppColors.bgCardColor,
      ),
      child: Row(
        children: [
          Container(
            width: 42.w,
            height: 42.h,
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: AppColors.kColor,
              borderRadius: BorderRadius.circular(100.r),
            ),
            child: SvgPicture.asset(
              AppIcons.lamp,
              width: 35.w,
              height: 35.h,
              color: AppColors.secondaryColorLight,
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: AutoSizeText(
              'Ai Tip: Turning off unused devices can help reduce your total energy cost.',
              style: Theme.of(context).textTheme.bodySmall,
              overflow: TextOverflow.ellipsis,
              maxLines: 3,
              softWrap: true,
              maxFontSize: 16,
              minFontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}
