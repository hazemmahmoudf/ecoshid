// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
  const CardDetails({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        final isLoading =
            state.devicePowerStatusById[id] == RequestState.loading ||
            state.getDeviceHealthStatus == RequestState.loading;
        final status = state.device?.status.toLowerCase() ?? '';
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
                          icon: state.device?.category.categoryIcon ?? "",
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
                                state.device?.name.capitalizeFirst() ??
                                    "device name",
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
                                "Category: ${state.device?.category.name} ",
                                style: Theme.of(context).textTheme.bodyMedium!
                                    .copyWith(
                                  // fontSize: 13.sp,
                                  fontWeight: FontWeight.w500,
                                  // color: Colors.white
                                  // color: isDeviceOn
                                  //     ? AppColors.secondaryColor
                                  //     : AppColors.labelsColor,
                                ),
                              ),
                              SizedBox(height: 2.w),
                              Text(
                               "Location: ${state.device?.location.name} ",
                                style: Theme.of(context).textTheme.bodyMedium!
                                    .copyWith(
                                      // fontSize: 13.sp,
                                      fontWeight: FontWeight.w500,
                                      // color: isDeviceOn
                                      //     ? AppColors.secondaryColor
                                      //     : AppColors.labelsColor,
                                    ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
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
