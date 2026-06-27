// ignore_for_file: deprecated_member_use

import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/helper/functions/box_decoation.dart';
import '../../../../../core/widgets/icon_widget.dart';
import '../../../data/models/notification_model.dart';

class NotificationItem extends StatelessWidget {
  final NotificationModel notification;
  final VoidCallback onTap;

  const NotificationItem({
    super.key,
    required this.notification,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isRead = notification.isRead ?? false;
    final type = notification.type ?? '';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
        decoration: kBoxDecoration(hasBoxShadow: false).copyWith(
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isRead
                ? AppColors.borderLineColor.withOpacity(0.25)
                : _getIconBackgroundColor(type).withOpacity(0.4),
          ),
          color: AppColors.bgCardColor.withOpacity(0.12),
        ),
        child: Stack(
          children: [
            Column(
              children: [
                !isRead ? SizedBox(height: 10.h) : SizedBox.shrink(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Notification icon
                    IconWidget(
                      icon: _getIconForType(type),
                      borderRadius: 50.r,
                      width: 24.w,
                      height: 24.h,
                      bgColor: _getIconBackgroundColor(type),
                    ),


                    SizedBox(width: 12.w),
                    // Notification content
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  notification.title ?? 'Notification',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primaryTextColor,
                                  ),
                                ),
                              ),

                              SizedBox(width: 8.w),
                              Text(
                                _formatDate(
                                  notification.sentAt ??
                                      notification.createdAt ??
                                      '',
                                ),
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  color: AppColors.secondaryTextColor,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            notification.body ??"",
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: AppColors.secondaryTextColor,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (!isRead)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  width: 10.w,
                  height: 10.w,
                  decoration: const BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _getIconForType(String type) {
    switch (type) {
      case 'READING_ALERT':
        return AppIcons.reading;

      case 'PLAN_LIMIT_REACHED':
        return AppIcons.warning;

      case 'PLAN_LIMIT_APPROACHING':
        return AppIcons.warning;

      case 'ABNORMAL_USAGE':
        return AppIcons.trendingUp;

      case 'DEVICE_OFF':
        return AppIcons.turnOff;

      case 'DEVICE_ON':
        return AppIcons.turnOn;

      default:
        return AppIcons.notification;
    }
  }

  Color _getIconColor(String type) {
    switch (type) {
      case 'PLAN_LIMIT_REACHED':
      case 'ABNORMAL_USAGE':
        return AppColors.errorColor;

      case 'PLAN_LIMIT_APPROACHING':
        return Colors.orange;

      case 'READING_ALERT':
        return AppColors.primaryColor;

      case 'DEVICE_OFF':
        return Colors.grey;

      case 'DEVICE_ON':
        return Colors.green;

      default:
        return AppColors.primaryColor;
    }
  }

  Color _getIconBackgroundColor(String type) {
    switch (type) {
      case 'PLAN_LIMIT_REACHED':
      case 'ABNORMAL_USAGE':
        return AppColors.errorColor.withOpacity(0.15);

      case 'PLAN_LIMIT_APPROACHING':
        return Colors.orange.withOpacity(0.15);

      case 'READING_ALERT':
        return AppColors.primaryColor.withOpacity(0.15);

      case 'DEVICE_OFF':
        return Colors.grey.withOpacity(0.15);

      case 'DEVICE_ON':
        return Colors.green.withOpacity(0.15);

      default:
        return AppColors.primaryColor.withOpacity(0.15);
    }
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inMinutes < 1) {
        return 'Just now';
      } else if (difference.inMinutes < 60) {
        return '${difference.inMinutes}m ago';
      } else if (difference.inHours < 24) {
        return '${difference.inHours}h ago';
      } else if (difference.inDays == 1) {
        return 'Yesterday';
      } else if (difference.inDays < 7) {
        return '${difference.inDays}d ago';
      } else {
        return DateFormat('MMM dd, yyyy').format(date);
      }
    } catch (e) {
      return '';
    }
  }
}
