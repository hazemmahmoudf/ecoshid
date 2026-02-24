// ignore_for_file: deprecated_member_use
import 'package:ecoshid/core/widgets/text_loading.dart';
import 'package:ecoshid/feature/devices/logic/device_cubit/device_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/helper/functions/box_decoation.dart';
import '../../../../core/utils/enums.dart';
import '../../../../core/widgets/icon_widget.dart';
import '../../logic/device_cubit/device_cubit.dart';

class CardDetails extends StatelessWidget {
  const CardDetails({super.key, required this.isActive});
  final bool isActive;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        final isLoading = state.getDeviceState == RequestState.loading;

        return Container(
          decoration: kBoxDecoration(
            boxShadowColor: AppColors.primaryTextColor.withOpacity(0.1),
            hasBoxShadow: true,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    isLoading
                        ? const CircleAvatar(
                            radius: 35,
                            backgroundColor: AppColors.labelsColor,
                          )
                        : IconWidget(
                            isActive: state.device?.status == 'ON',
                            icon: AppIcons.tvNews,
                            borderRadius: 50.r,
                            width: 38.w,
                            height: 38.h,
                          ),
                    SizedBox(width: 18.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        isLoading
                            ? TextLoading.buildSkeleton(width: 70, height: 10)
                            : Text(
                                state.device?.location ?? '',
                                style: Theme.of(context).textTheme.bodyMedium!
                                    .copyWith(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                              ),
                        SizedBox(height: 4.h),
                        isLoading
                            ? TextLoading.buildSkeleton(width: 70, height: 10)
                            : Text(
                                'Device is ${state.device?.status}',
                                style: Theme.of(context).textTheme.bodyMedium!
                                    .copyWith(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.bold,
                                      color: (state.device?.status == 'on')
                                          ? AppColors.secondaryColor
                                          : AppColors.labelsColor,
                                    ),
                              ),
                      ],
                    ),
                  ],
                ),
                isLoading
                    ? const CircleAvatar(
                        radius: 35,
                        backgroundColor: AppColors.labelsColor,
                      )
                    : IconWidget(
                        isActive: state.device?.status == 'ON',
                        icon: AppIcons.bluetooth,
                        borderRadius: 50.r,
                        width: 38.w,
                        height: 38.h,
                      ),
              ],
            ),
          ),
        );
      },
    );
  }
}
