// ignore_for_file: deprecated_member_use
import 'package:ecoshid/feature/devices/data/models/device_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/helper/functions/box_decoation.dart';
import '../../../../core/utils/date_extensions.dart';
import '../../../../core/utils/request_state.dart';
import '../../../../core/widgets/icon_widget.dart';
import '../../logic/device/device_cubit.dart';
import '../../logic/device/device_state.dart';

class CardDetails extends StatelessWidget {
  const CardDetails({super.key, required this.isActive});
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<DeviceCubit, DeviceState, (DeviceModel?, RequestState)>(
      selector: (state) => (state.device, state.getDeviceStatus),
      builder: (context, data) {
        final device = data.$1;
        final requestState = data.$2;

        final isLoading = requestState == RequestState.loading;
        final status = device?.status.toLowerCase() ?? '';
        final isDeviceOn = status == 'on';

        return Skeletonizer(
          enabled: isLoading,
          child: Container(
            decoration: kBoxDecoration(
              boxShadowColor: AppColors.primaryTextColor.withOpacity(0.1),
              hasBoxShadow: true,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        IconWidget(
                          isActive: isDeviceOn,
                          icon: device?.category.categoryIcon??"",
                          borderRadius: 50.r,
                          width: 38.w,
                          height: 38.h,
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                device?.name.capitalizeFirst() ?? "",
                                style: Theme.of(context).textTheme.bodyMedium!
                                    .copyWith(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                'Device is ${status.toUpperCase()}',
                                style: Theme.of(context).textTheme.bodyMedium!
                                    .copyWith(
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.bold,
                                      color: isDeviceOn
                                          ? AppColors.secondaryColor
                                          : AppColors.labelsColor,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w),
                  IconWidget(
                    isActive: isDeviceOn,
                    icon: AppIcons.bluetooth,
                    borderRadius: 50.r,
                    width: 38.w,
                    height: 38.h,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
