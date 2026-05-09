import 'package:ecoshid/core/di/dependency_injection.dart';
import 'package:ecoshid/core/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/routing/app_router.dart';
import '../../../../all_devices/logic/all_devices/all_devices_cubit.dart';
import '../../../../all_devices/logic/all_devices/all_devices_state.dart';
import '../../../../device_details/logic/update_status/update_status_cubit.dart';
import '../../../../device_details/logic/update_status/update_status_state.dart';
import 'device_card.dart';

class DeviceCardListView extends StatelessWidget {
  const DeviceCardListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<UpdateStatusCubit>(),
      child: BlocListener<UpdateStatusCubit, UpdateStatusState>(
        listener: (context, state) {
          state.whenOrNull(
            loading: () {
              EasyLoading.show(
                maskType: EasyLoadingMaskType.black,
              );
            },
            success: () {
              EasyLoading.dismiss();
            },
            failure: (message) {
              EasyLoading.dismiss();

              CustomSnackBar.showError(
                context,
                message,
              );
            },
          );
        },
        child: BlocBuilder<AllDevicesCubit, AllDevicesState>(
          builder: (context, state) {
            return state.maybeWhen(
              success: (
                  devices,
                  selectedCategory,
                  selectedLocation,
                  isCategoryFilter,
                  ) {
                if (devices.isEmpty) {
                  return const Center(
                    child: Text(
                      'No devices found',
                    ),
                  );
                }

                return _buildGrid(
                  context,
                  devices,
                  false,
                );
              },
              loading: () {
                return _buildGrid(
                  context,
                  _dummyDevices,
                  true,
                );
              },
              error: (error) => Center(
                child: Text(
                  error.message ?? 'Error',
                ),
              ),
              orElse: () => const SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }

  Widget _buildGrid(
      BuildContext context,
      List<dynamic> devices,
      bool isLoading,
      ) {
    return Skeletonizer(
      enabled: isLoading,
      child: GridView.builder(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16.w,
          mainAxisSpacing: 16.h,
          childAspectRatio: 0.8,
        ),
        itemCount: isLoading ? 4 : devices.length.clamp(0, 4),
        itemBuilder: (context, index) {
          final device = devices[index];

          return DeviceCard(
            id: isLoading
                ? "loading_$index"
                : device.id,

            isLoading: isLoading,

            title: isLoading
                ? "Device Name"
                : device.name,

            consumption: isLoading
                ? "00.0 kwh"
                : "${device.lastReading?.todayConsumption ?? 0} kwh",

            leftIcon: isLoading
                ? ""
                : device.category.categoryIcon,

            rightIcon: AppIcons.bluetooth,

            location: isLoading
                ? "Room Name"
                : device.location.name,

            status: isLoading
                ? "OFF"
                : device.status,

            onStatusChanged: isLoading
                ? null
                : (value) async {
              final nextStatus =
              value ? "ON" : "OFF";

              await context
                  .read<UpdateStatusCubit>()
                  .emitUpdateDeviceStatus(
                device.id,
                nextStatus,
              );

              context
                  .read<AllDevicesCubit>()
                  .updateDeviceStatusLocally(
                device.id,
                nextStatus,
              );
            },

            onTap: () {
              context.push(
                '${AppRouter.kMainLayout}${AppRouter.kDeviceDetails}/${device.id}',
              );
            },
          )
              .animate(
            key: ValueKey(
              'device_anim_${isLoading ? index : device.id}_$index',
            ),
          )
              .fadeIn(
            delay: (100 * (index % 6)).ms,
            duration: 500.ms,
          )
              .slideY(
            begin: 0.3,
            end: 0,
            curve: Curves.easeOutQuad,
            delay: (100 * (index % 6)).ms,
          );
        },
      ),
    );
  }

  static const List<dynamic> _dummyDevices = [
    null,
    null,
    null,
    null,
    null,
    null,
  ];
}