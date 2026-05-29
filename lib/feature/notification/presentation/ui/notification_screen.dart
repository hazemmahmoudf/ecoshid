import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/constants/app_images.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/feature/notification/presentation/ui/widgets/notification_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    int items=4;
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            child: Column(
              children: [
                const CustomAppBar(label: "Notification"),
                Gap(32.h),
                (items==0)?Column(
                  children: [
                    Gap(123.h),
                    Image.asset(AppImages.onNotifications),
                  ],
                )  :
                    Expanded(
                      child: ListView.separated(
                        itemBuilder: (BuildContext context, int index) {
                          return   Dismissible(
                            key: Key(index.toString()),
                            direction: DismissDirection.endToStart,
                            child: const NotificationCard(
                              image: AppIcons.fridge,
                              title: "High Power Usage Detected",
                              time: "5 min ago",
                              des:
                              "Your air conditioner has consumed 1.5kW more than usual",
                              color: AppColors.secondaryColor,
                            ),
                          );
                        }, separatorBuilder: (BuildContext context, int index) {
                        return  Gap(10.h);
                      }, itemCount: items,

                      ),
                    ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
