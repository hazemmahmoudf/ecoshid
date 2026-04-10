import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/utils/request_state.dart';
import '../../../../devices/logic/device/device_cubit.dart';
import '../../../../devices/logic/device/device_state.dart';
import 'device_card_icons.dart';
import 'device_card_text.dart';
import '../../../../../core/widgets/toggle_switch.dart';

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
    this.isLoading=false,
    this.forHome=false,
  });

  final String id;
  final String title;
  final String consumption;
  final String location;
  final String leftIcon;
  final String rightIcon;
  final String status;
  final VoidCallback? onTap;
  final bool isLoading;
  final bool forHome;

  @override
  Widget build(BuildContext context) {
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
        ),
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DeviceCardIcons(
                isLoading: isLoading,
                leftIcon: leftIcon,
                rightIcon: rightIcon,
                isOn: status == "ON",
              ),
              SizedBox(height: 12.h),

              Expanded(
                child: DeviceCardText(
                  title: title,
                  consumption: consumption,
                  location: location,
                  isOn: status == "ON",
                  forHome: forHome,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 8.h),
                child: Divider(
                  color: Colors.white.withValues(alpha: 0.15),
                  thickness: 1.2,
                ),
              ),

              BlocBuilder<DeviceCubit, DeviceState>(
                builder: (context, state) {

                  final isUpdating =
                      state.devicePowerStatusById[id] == RequestState.loading;

                  if (isUpdating) {
                    return SizedBox(
                      height: 31.h,
                      child: const Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.secondaryColorLight,
                        ),
                      ),
                    );
                  }

                  return ToggleSwitch(
                    isOn: status ,
                    onChanged: (value) {
                      context.read<DeviceCubit>().updateDeviceStatus(
                        id,
                        value ? "ON" : "OFF",
                      );
                    },
                  );
                },
              )            ],
          ),
        ),
      ),
    );
  }
}