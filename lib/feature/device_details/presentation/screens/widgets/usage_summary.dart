// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/helper/functions/box_decoation.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../home/presentation/screens/widgets/present_indicator.dart';

class UsageSummary extends StatelessWidget {
  const UsageSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: kBoxDecoration(
      boxShadowColor: AppColors.primaryColor.withOpacity(0.1),
    hasBoxShadow: true,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16.0.h, horizontal: 8.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Usage Summary',
                  style: AppTheme.darkTheme.textTheme.headlineLarge,
                ),
                SizedBox(height: 8.h),
                Text(
                  'Track your device’s daily performance.',
                  style: AppTheme.darkTheme.textTheme.headlineSmall,
                ),
              ],
            ),
            SizedBox(height: 32.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SvgPicture.asset(AppIcons.power, width: 22, height: 22),
                       // SizedBox(width: 18.w,),
                        Text(
                          ' Current Power :',
                          style: AppTheme.darkTheme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Text(
                        'High consumption',
                        style: AppTheme.darkTheme.textTheme.bodySmall!.copyWith(
                          color: Colors.red,
                        ),
                      ),
                    ),
                    Text(
                      '250W',
                      style: AppTheme.darkTheme.textTheme.headlineMedium,
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SvgPicture.asset(
                          AppIcons.timer2,
                          width: 18,
                          height: 18,
                        ),
                        Text(
                          ' Usage Time Today :',
                          style: AppTheme.darkTheme.textTheme.bodySmall!.copyWith(
                            fontSize: 13.sp,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '2h 30m',
                      style: AppTheme.darkTheme.textTheme.headlineMedium,
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SvgPicture.asset(AppIcons.money, width: 22, height: 22),
                        //SizedBox(width: 20.w,),
                        Text(
                          ' Estimated Cost :',
                          style: AppTheme.darkTheme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                    Text(
                      '4.75 EGP',
                      style: AppTheme.darkTheme.textTheme.headlineMedium,
                    ),
                  ],
                ),
                Spacer(),
                PresentIndicator(
                  percent: 0.3,
                  label: 'Today’s Usage ',
                  value: '1.2 KWh',
                  radius: 90,
                ),
              ],
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}
