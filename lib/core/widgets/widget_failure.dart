// ignore_for_file: deprecated_member_use

import 'package:ecoshid/core/networking/api_error_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_colors.dart';
import 'custom_button.dart';

class WidgetFailure extends StatelessWidget {
  const WidgetFailure({
    super.key,
    this.errorModel,
    this.onRetry,
  });

  final ApiErrorModel? errorModel;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final int code = errorModel?.code ?? -7;

    // --- Error Mapping Logic ---
    String errorSource;
    IconData errorIcon;
    Color statusColor;

    switch (code) {
      case -10: // Model Parsing Error
        errorSource = "App Mapping Error (Bug)";
        errorIcon = Icons.bug_report_rounded;
        statusColor = Colors.orange;
        break;
      case -6: // No Internet
        errorSource = "No Internet Connection";
        errorIcon = Icons.wifi_off_rounded;
        statusColor = Colors.blueGrey;
        break;
      case -1:
      case -3:
      case -4: // Timeouts
        errorSource = "Connection Timeout";
        errorIcon = Icons.timer_off_rounded;
        statusColor = Colors.brown;
        break;
      case 401:
      case 403: // Auth Errors
        errorSource = "Authentication Error";
        errorIcon = Icons.lock_person_rounded;
        statusColor = Colors.deepPurple;
        break;
      case 404: // Not Found
        errorSource = "Resource Not Found (404)";
        errorIcon = Icons.search_off_rounded;
        statusColor = Colors.indigo;
        break;
      case 400:
      case 422: // Bad Request
        errorSource = "Request Error (Invalid Data)";
        errorIcon = Icons.report_problem_rounded;
        statusColor = Colors.amber.shade900;
        break;
      case 500: // Server Error
        errorSource = "Server Maintenance (500)";
        errorIcon = Icons.dns_rounded;
        statusColor = Colors.red;
        break;
      default:
        errorSource = "Unexpected Error";
        errorIcon = Icons.error_outline_rounded;
        statusColor = Colors.red;
    }

    String displayMessage = errorModel?.message ?? 'Failed to load data. Please try again.';

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(40.sp),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              errorIcon,
              color: statusColor,
              size: 80.sp,
            ),
          ),
          SizedBox(height: 32.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: statusColor.withOpacity(0.3)),
            ),
            child: Text(
              errorSource.toUpperCase(),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
            ),
          ),
          SizedBox(height: 16.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: Text(
              displayMessage,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    height: 1.4,
                  ),
            ),
          ),
          SizedBox(height: 50.h),
          if (onRetry != null)
            CustomButton(
              onPressed: onRetry!,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.refresh, color: AppColors.background2Color),
                  SizedBox(width: 8.w),
                  Text(
                    'Try Again',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: AppColors.background2Color,
                        ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
