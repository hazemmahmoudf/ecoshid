// ignore_for_file: strict_top_level_inference
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../logic/notification_cubit.dart';
import '../../logic/notification_state.dart';
import 'widgets/notification_item.dart';
import 'widgets/notification_skeleton.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<NotificationCubit>().getMyNotifications();
    _setupForegroundListener();
  }

  void _setupForegroundListener() {
    FirebaseMessaging.onMessage.listen((message) {
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          context.read<NotificationCubit>().getMyNotifications();
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.forestGreen,
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(16.w),
                child: CustomAppBar(label: 'Notifications'),
              ),
              Expanded(
                child: BlocBuilder<NotificationCubit, NotificationState>(
                  builder: (context, state) {
                    return state.when(
                      initial: () => const SizedBox.shrink(),
                      loading: () => const NotificationSkeleton(),
                      success: (notifications) {
                        if (notifications.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.notifications_none,
                                  size: 80.sp,
                                  color: AppColors.secondaryTextColor,
                                ),
                                SizedBox(height: 16.h),
                                Text(
                                  'No notifications yet',
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    color: AppColors.secondaryTextColor,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        return RefreshIndicator(
                          onRefresh: () async {
                            context
                                .read<NotificationCubit>()
                                .getMyNotifications();
                          },
                          color: AppColors.primaryColor,
                          backgroundColor: AppColors.bgCardColor,
                          child: ListView.separated(
                            padding: EdgeInsets.all(16.w),
                            itemCount: notifications.length,
                            separatorBuilder: (context, index) =>
                                SizedBox(height: 12.h),
                            itemBuilder: (context, index) {
                              final notification = notifications[index];
                              return NotificationItem(
                                notification: notification,
                                onTap: () {
                                  if (notification.isRead == false) {
                                    context
                                        .read<NotificationCubit>()
                                        .markNotificationAsRead(
                                          notification.id ?? '',
                                        );
                                  }
                                  // Handle navigation based on notification type
                                  
                                },
                              );
                            },
                          ),
                        );
                      },
                      error: (error) => Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              size: 80.sp,
                              color: AppColors.errorColor,
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              error,
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: AppColors.errorColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 24.h),
                            ElevatedButton(
                              onPressed: () {
                                context
                                    .read<NotificationCubit>()
                                    .getMyNotifications();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryColor,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 32.w,
                                  vertical: 12.h,
                                ),
                              ),
                              child: Text(
                                'Retry',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  color: AppColors.primaryTextColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      markingAsRead: () => const SizedBox.shrink(),
                      markedAsRead: () => const SizedBox.shrink(),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}
