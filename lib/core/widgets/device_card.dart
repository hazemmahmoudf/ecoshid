import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../feature/home/presentation/widgets/device_card_icons.dart';

class DeviceCard extends StatelessWidget {
  const DeviceCard({
    super.key,
    required this.id,
    required this.title,
    required this.consumption,
    required this.location,
    required this.leftIcon,
    required this.rightIcon,
    required this.status,
    this.onTap,
    this.onStatusChanged,
    this.isLoading = false,
    this.isSwitchLoading = false,
    this.forHome = false,
    this.iconName,
  });

  final String id;
  final String title;
  final String consumption;
  final String location;
  final String leftIcon;
  final String rightIcon;
  final String status;

  final VoidCallback? onTap;
  final Function(bool)? onStatusChanged;
  final String? iconName;
  final bool isLoading;
  final bool isSwitchLoading;
  final bool forHome;

  @override
  Widget build(BuildContext context) {
    final bool isOn = status == "ON";

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(10.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.kColor, AppColors.backGroundColor],
          ),
          border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ICONS
            DeviceCardIcons(isLoading: isLoading,iconName: iconName, leftIcon: leftIcon, rightIcon: rightIcon, isOn: isOn),

            SizedBox(height: 10.h),

            /// TITLE
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontSize: 11.sp,
              ),
            ),

            if (forHome) ...[
              SizedBox(height: 2.h),
              Text(
                location,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 11.sp,
                ),
              ),
            ],

            SizedBox(height: 2.h),

            /// CONSUMPTION
            Text(
              consumption,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                color: isOn ? AppColors.primaryColor : AppColors.secondaryTextColor,
              ),
            ),

            const Spacer(),

            Divider(color: Colors.white.withValues(alpha: 0.12), height: 1),

            SizedBox(height: 6.h),

            /// SWITCH (INLINE - NO WIDGET)
            GestureDetector(
              onTap: isSwitchLoading
                  ? null
                  : () {
                      if (onStatusChanged != null) {
                        onStatusChanged!(!isOn);
                      }
                    },
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 44,
                    height: 24,
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: isOn ? AppColors.primaryColor : AppColors.labelsColor,
                    ),
                    child: Align(
                      alignment: isOn ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        width: 18,
                        height: 18,
                        decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                        child: isSwitchLoading
                            ? const Padding(
                                padding: EdgeInsets.all(3),
                                child: CircularProgressIndicator(strokeWidth: 1.5),
                              )
                            : null,
                      ),
                    ),
                  ),

                  const Spacer(),

                  Text(
                    isOn ? "ON" : "OFF",
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: isOn ? AppColors.orangeColor : AppColors.secondaryTextColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
