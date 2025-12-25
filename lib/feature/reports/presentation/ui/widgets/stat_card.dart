import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/helper/functions/box_decoation.dart';
class StatCard extends StatelessWidget {
  final String label;
  final String value;
  final String iconPath;
  const StatCard({super.key, required this.label, required this.value, required this.iconPath});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 152.w,
      height: 70.h,
      decoration: kBoxDecoration(
        hasBoxShadow: false,
        isGradient: false,
      ).copyWith(
        color: AppColors.primaryColor.withValues(alpha: 0.1),
          border: Border.all(
      color: AppColors.borderLineColor
      )
      ),
      child:  Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(iconPath),
                  Text(label,style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 10.sp,
                      color: AppColors.secondaryTextColor
                  ),),
                ],
              ),
              Text(value,style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.background2Color,
                  fontWeight: FontWeight.w700
              ),)
            ],
          ),
        ],
      ),
    );
  }
}
