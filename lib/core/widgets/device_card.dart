import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/toggle_switch.dart';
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
  final bool isSwitchLoading;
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
            colors: [AppColors.kColor, AppColors.backGroundColor],
          ),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.06),
            width: 1,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(12.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ICONS ROW
              DeviceCardIcons(
                isLoading: isLoading,
                leftIcon: leftIcon,
                rightIcon: rightIcon,
                isOn: isOn,
              ),

              const Spacer(),

              // TITLE
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.primaryTextColor,
                  fontWeight: FontWeight.w600,
                ),
              ),

              // LOCATION
              if (forHome) ...[
                Gap(2.h),
                Text(
                  location,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.secondaryTextColor,
                  ),
                ),
              ],

              Gap(4.h),

              // CONSUMPTION
              Text(
                consumption,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: isOn
                      ? AppColors.primaryColor
                      : AppColors.secondaryTextColor,
                ),
              ),

              Gap(8.h),

              Divider(
                color: Colors.white.withValues(alpha: 0.12),
                thickness: 1,
                height: 1,
              ),

              Gap(8.h),

              // TOGGLE
              ToggleSwitch(
                isOn: isOn,
                isLoading: isSwitchLoading,
                onChanged: onStatusChanged,
              ),
            ],
          ),
        ),
      ),
    );
  }
}