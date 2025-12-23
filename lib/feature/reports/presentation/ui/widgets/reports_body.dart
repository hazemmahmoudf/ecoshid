import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/helper/functions/box_decoation.dart';

class ReportsBody extends StatelessWidget {
  const ReportsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(label: "Reports"),
        Gap(24.h),
        Container(
          width: double.infinity,
          decoration: kBoxDecoration(
            boxShadowColor: AppColors.primaryColor.withValues(alpha: 0.1),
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
                    Gap(10.h),
                    CircularPercentIndicator(
                      radius: 80,
                      percent: 0.7,
                      lineWidth: 25,
                      backgroundColor: Colors.white,
                      circularStrokeCap: CircularStrokeCap.round,
                      linearGradient: LinearGradient(
                        colors: [AppColors.kColor, AppColors.primaryColor],
                      ),
                      center: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Complete",
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          Text(
                            "70%",
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),
                    Gap(20.h),
                    Text(
                      "You’ve used 70% of your monthly plan.",
                      style: Theme.of(
                        context,
                      ).textTheme.headlineMedium?.copyWith(fontSize: 14.sp),
                    ),
                    Gap(19.h),
                    Row(
                      children: [
                        Container(
                          decoration: kBoxDecoration(
                            hasBoxShadow: false,
                            isGradient: true,
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 16.0.h,
                              horizontal: 25.w,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SvgPicture.asset(AppIcons.power),
                                        Text("Total Cost :  ",style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                          fontSize: 10.sp,
                                          color: AppColors.secondaryTextColor
                                        ),),
                                      ],
                                    ),
                                    Text("43.75 EGP",style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      fontSize: 14.sp,
                                      color: AppColors.background2Color,
                                      fontWeight: FontWeight.w700
                                    ),)
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
