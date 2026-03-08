import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/constants/app_images.dart' show AppImages;

import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:ecoshid/feature/devices/logic/device/device_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../../../core/routing/app_router.dart';

class AddedDeviceScreen extends StatelessWidget {
  final DeviceCubit? cubit;

  const AddedDeviceScreen({super.key, this.cubit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(right: 16, left: 16),
            child: SizedBox(
              height: MediaQuery.of(context).size.height,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Gap(100),
                    Image.asset(AppImages.checkMarkSuccess),
                    const Gap(34),
                    Text(
                      'Device Added Successfully!',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Your device is now ready to use',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 28.h),
                      child: CustomButton(
                        onPressed: () async {
                          if (cubit != null) {
                            await cubit!.getDevices();
                          } else {
                            // محاولة استخدام getIt كـ fallback
                            await getIt<DeviceCubit>().getDevices();
                          }

                          if (context.mounted) {
                            context.go(
                              AppRouter.kMainLayout,
                              extra: {'initialIndex': 3},
                            );
                          }
                        },
                        child: Text(
                          'Go to devices',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      ),
                    ),
                    CustomButton(
                      onPressed: () {
                        context.pushReplacement(AppRouter.kAddNewDevice);
                      },
                      isActive: false,
                      color: AppColors.lineColor,
                      child: Text(
                        'Add another device',
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ),
                    SizedBox(height: 200.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
