// ignore_for_file: deprecated_member_use

import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/retry_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';

class NoInternetScreen extends StatelessWidget {
  final VoidCallback onRetry;

  const NoInternetScreen({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.wifi_off_rounded,
                  size: 120.sp,
                  color: AppColors.labelsColor,
                ),
                SizedBox(height: 32.h),
                Text(
                  'No Internet Connection',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16.h),
        
                Text(
                  'Please check your internet connection and try again',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.labelsColor,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 48.h),
                RetryButton(
                  text: 'Retry',
                  borderColor: AppColors.primaryColor,
                  onTap: onRetry,
                  showIcon: true,
                  icon: Icons.refresh_rounded,
                  iconColor: AppColors.secondaryColor,
                ),
                SizedBox(height: 16.h),
        
                Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: AppColors.bgCardColor,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: AppColors.labelsColor.withOpacity(0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Troubleshooting Tips:',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      _buildTip('Turn on Wi-Fi or mobile data'),
                      SizedBox(height: 8.h),
                      _buildTip('Check airplane mode is off'),
                      SizedBox(height: 8.h),
                      _buildTip('Check your network settings'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTip(String text) {
    return Row(
      children: [
        Icon(
          Icons.check_circle_outline,
          size: 16.sp,
          color: AppColors.labelsColor,
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 13.sp, color: AppColors.labelsColor),
          ),
        ),
      ],
    );
  }
}
