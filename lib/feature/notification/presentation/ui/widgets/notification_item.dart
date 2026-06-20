// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../../core/constants/app_colors.dart';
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
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: AppColors.backGroundColor.withOpacity(0.23),
          borderRadius: BorderRadius.circular(22.r),
          border: Border.all(
            color: !isRead? AppColors.primaryColor.withOpacity(0.5) : Colors.transparent,
            width: 1,
          ),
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
                    Container(
                      padding: EdgeInsets.all(10.w),
                      decoration: BoxDecoration(
                        color: _getIconBackgroundColor(type),
                        borderRadius: BorderRadius.circular(22.r),
                      ),
                      child: Icon(
                        _getIconForType(type),
                        color: _getIconColor(type),
                        size: 24.sp,
                      ),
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
                                    fontSize: 13.sp,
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
                                  fontSize: 12.sp,
                                  color: AppColors.secondaryTextColor,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            notification.body ?? '',
                            style: TextStyle(
                              fontSize: 14.sp,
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

  IconData _getIconForType(String type) {
    switch (type) {
      case 'READING_ALERT':
        return Icons.menu_book;

      case 'PLAN_LIMIT_REACHED':
        return Icons.block;

      case 'PLAN_LIMIT_APPROACHING':
        return Icons.warning_amber_rounded;

      case 'ABNORMAL_USAGE':
        return Icons.trending_up;

      case 'DEVICE_OFF':
        return Icons.power_off;

      case 'DEVICE_ON':
        return Icons.power;

      default:
        return Icons.notifications;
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
