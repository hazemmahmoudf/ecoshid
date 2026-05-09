import 'package:ecoshid/core/di/dependency_injection.dart';
import 'package:ecoshid/core/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/routing/app_router.dart';
import '../../../device_details/logic/update_status/update_status_cubit.dart';
import '../../../device_details/logic/update_status/update_status_state.dart';
import '../../../home/presentation/screens/widgets/device_card.dart';
import '../../logic/all_devices/all_devices_cubit.dart';
import '../../logic/all_devices/all_devices_state.dart';

class DeviceGridSection extends StatelessWidget {
  const DeviceGridSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<UpdateStatusCubit>(),
      child: BlocListener<
          UpdateStatusCubit,
          UpdateStatusState>(
        listener: (context, state) {
          state.whenOrNull(
            loading: () {
              EasyLoading.show(
                maskType:
                EasyLoadingMaskType.black,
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

        child: BlocBuilder<
            AllDevicesCubit,
            AllDevicesState>(
          builder: (context, state) {
            return state.maybeWhen(
              success: (
                  devices,
                  selectedCategory,
                  selectedLocation,
                  isCategoryFilter,
                  ) {
                if (devices.isEmpty) {
                  return const SliverToBoxAdapter(
                    child: Center(
                      child: Text(
                        'No devices found',
                      ),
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

              error: (error) =>
                  SliverToBoxAdapter(
                    child: Center(
                      child: Text(
                        error.message ?? 'Error',
                      ),
                    ),
                  ),

              orElse: () =>
              const SliverToBoxAdapter(
                child: SizedBox.shrink(),
              ),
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
    return Skeletonizer.sliver(
      enabled: isLoading,

      child: SliverGrid(
        gridDelegate:
        SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16.w,
          mainAxisSpacing: 16.h,
          childAspectRatio: 0.8,
        ),

        delegate:
        SliverChildBuilderDelegate(
              (context, index) {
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

              rightIcon:
              AppIcons.bluetooth,

              location: isLoading
                  ? "Room Name"
                  : device.location.name,

              status: isLoading
                  ? "OFF"
                  : device.status,

              onStatusChanged:
              isLoading
                  ? null
                  : (value) async {
                final nextStatus =
                value
                    ? "ON"
                    : "OFF";

                await context
                    .read<
                    UpdateStatusCubit>()
                    .emitUpdateDeviceStatus(
                  device.id,
                  nextStatus,
                );

                context
                    .read<
                    AllDevicesCubit>()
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
              delay:
              (100 * (index % 6)).ms,
              duration: 500.ms,
            )
                .slideY(
              begin: 0.3,
              end: 0,
              curve:
              Curves.easeOutQuad,
              delay:
              (100 * (index % 6)).ms,
            );
          },

          childCount:
          isLoading
              ? 6
              : devices.length,
        ),
      ),
    );
  }

  static const List<dynamic>
  _dummyDevices = [
    null,
    null,
    null,
    null,
    null,
    null,
  ];
}