// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/constants/app_colors.dart';
class StatCard extends StatelessWidget {
  final String label;
  final String value;
  final String iconPath;
  const StatCard({super.key, required this.label, required this.value, required this.iconPath});

  @override
  Widget build(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context);
    return Container(
      // width: 160.w,
      padding: EdgeInsets.symmetric(vertical: 10.h,horizontal: 8.w),
      decoration:BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(20.r),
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
                  Flexible(
                    child: Text(label,style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 14.sp.clamp(5, 14),
                        color: AppColors.secondaryTextColor
                    ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              Text(value,style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12.sp,
                  color: AppColors.background2Color,
                  fontWeight: FontWeight.w700
              ),

                maxLines: 1,
              )
            ],
          ),
        ],
      ),
    );
  }
}