import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/helper/functions/box_decoation.dart';
import '../../../../core/shared/models/device_model.dart';
import '../../../../core/widgets/icon_widget.dart';

class CardDetails extends StatelessWidget {
  const CardDetails({
    super.key,
    required this.device,
  });

  final DeviceModel? device;

  @override
  Widget build(BuildContext context) {
    final bool isDeviceOn = device?.status.toUpperCase() == 'ON';

    return Container(
      decoration: kBoxDecoration(
        boxShadowColor: AppColors.primaryTextColor.withOpacity(0.1),
        hasBoxShadow: true,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 12.w,
          vertical: 12.h,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  IconWidget(
                    isActive: isDeviceOn,
                    icon: device?.category.categoryIcon ?? "",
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
                          device?.name ?? "Device Name",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium!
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
                          device?.location.name ?? "Location",
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall!
                              .copyWith(
                            fontWeight: FontWeight.w700,
                            color: isDeviceOn
                                ? AppColors.secondaryColor
                                : AppColors.labelsColor,
                          ),
                        ),

                        SizedBox(height: 2.h),

                        Text(
                          device?.category.name ?? "Category",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(
                            color: AppColors.background2Color,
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
    );
  }
}