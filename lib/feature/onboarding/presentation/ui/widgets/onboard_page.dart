import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class OnboardPage extends StatelessWidget {
  final String image;
  final String title;
  final String des;

  const OnboardPage({
    super.key,
    required this.image,
    required this.title,
    required this.des,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.height < 700;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          SizedBox(height: isSmall ? 30.h : 60.h),

          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: size.height *  0.35 ,
              maxWidth: size.width * 0.9,
            ),
            child: Image.asset(
              image,
              fit: BoxFit.contain,
            ),
          ),

          SizedBox(height: isSmall ? 25.h : 40.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                fontSize: isSmall ? 18.sp :22.sp,
              ),
            ),
          ),

          SizedBox(height: 12.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Text(
              des,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: isSmall ?12.sp : 14.sp,
                color: AppColors.secondaryTextColor,
                height: 1.4,
              ),
            ),
          ),

          SizedBox(height: isSmall ? 10.h : 20.h),
        ],
      ),
    );
  }
}