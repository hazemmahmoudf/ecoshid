import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/toggle_switch.dart';
import '../../feature/home/presentation/widgets/device_card_icons.dart';
import 'device_card_text.dart';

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
    this.forHome = false,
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
  final bool isLoading;
  final bool forHome;

  @override
  Widget build(BuildContext context) {
    final bool isOn = status == "ON";

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.kColor,
              AppColors.backGroundColor,
            ],
          ),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.05),
            width: 1,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// ICONS
              DeviceCardIcons(
                isLoading: isLoading,
                leftIcon: leftIcon,
                rightIcon: rightIcon,
                isOn: isOn,
              ),

              SizedBox(height: 12.h),

              /// TEXTS
              Flexible(
                child: DeviceCardText(
                  title: title,
                  consumption: consumption,
                  location: location,
                  isOn: isOn,
                  forHome: forHome,
                ),
              ),

              SizedBox(height: 8.h),

              /// DIVIDER
              Divider(
                color: Colors.white.withValues(alpha: 0.15),
                thickness: 1.2,
              ),

              /// TOGGLE
              ToggleSwitch(
                isOn: isOn,
                onChanged: onStatusChanged,
              ),
            ],
          ),
        ),
      ),
    );
  }
}