// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/helper/functions/box_decoation.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../home/presentation/screens/widgets/icon_widget.dart';

class CardDetails extends StatelessWidget {
  const CardDetails({super.key,required this.isActive});
final bool isActive;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: kBoxDecoration(
        boxShadowColor: AppColors.primaryTextColor.withOpacity(0.1),
        hasBoxShadow: true,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconWidget(
                  isActive: isActive,
                  icon: AppIcons.tvNews,
                  borderRadius: 50.r,
                  width: 38.w,
                  height: 38.h,
                ),
                SizedBox(width: 18.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Living Room',
                      style: AppTheme.darkTheme.textTheme.bodyMedium!.copyWith(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Device is On',
                      style: AppTheme.darkTheme.textTheme.bodyMedium!.copyWith(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: isActive? AppColors.secondaryColor : AppColors.labelsColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            IconWidget(
              isActive: isActive,
              icon: AppIcons.bluetooth,
              borderRadius: 50.r,
              width: 38.w,
              height: 38.h,
            ),
          ],
        ),
      ),
    );
  }
}
