// ignore_for_file: deprecated_member_use

import 'package:ecoshid/feature/notification/presentation/ui/widgets/notification_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../data/models/notification_model.dart';

class NotificationSkeleton extends StatelessWidget {
  const NotificationSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Skeletonizer(
            enabled: true,
            enableSwitchAnimation: true,
            effect: ShimmerEffect(
              baseColor: AppColors.bgCardColor,
              highlightColor: AppColors.primaryColor.withOpacity(0.3),
              duration: const Duration(seconds: 1),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
          
                children: [
                  SingleChildScrollView(
                    child: ListView.separated(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: 7,
                      separatorBuilder: (context, index) => SizedBox(height: 12.h),
                      itemBuilder: (context, index) {
                        return InkWell(
                          borderRadius: BorderRadius.circular(12.r),
                          child:NotificationItem(notification: NotificationModel(
                            title: "notification title",
                            body: "notification description",
                            type: "",
          
                          ), onTap: (){}),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
