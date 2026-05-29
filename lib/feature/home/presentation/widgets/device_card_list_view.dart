import 'package:ecoshid/core/di/dependency_injection.dart';
import 'package:ecoshid/core/routing/routes.dart';
import 'package:ecoshid/core/utils/date_extensions.dart';
import 'package:ecoshid/core/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../all_devices/logic/all_devices/all_devices_cubit.dart';
import '../../../device_details/logic/update_status/update_status_cubit.dart';
import '../../../device_details/logic/update_status/update_status_state.dart';
import '../../../../core/widgets/device_card.dart';
import '../../logic/home/home_cubit.dart';

class DeviceCardListView extends StatelessWidget {
  final List<dynamic> devices;
  final bool isLoading;

  const DeviceCardListView({
    super.key,
    required this.devices,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    // If loading from home, show 4 dummy cards for skeletonizer
    final List<dynamic> displayedDevices = isLoading
        ? [null, null, null, null]
        : List<dynamic>.from(devices);

    if (!isLoading) {
      displayedDevices.sort((a, b) => _getConsumption(b).compareTo(_getConsumption(a)));
    }

    final topFourDevices = displayedDevices.take(4).toList();

    return LayoutBuilder(
      builder: (context, constraints) {

        final itemWidth = (constraints.maxWidth - 10.w) / 2;
        final itemHeight =  170.h;

        return GridView.builder(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10.w,
            mainAxisSpacing: 10.h,
            childAspectRatio: itemWidth / itemHeight,
          ),
          itemCount: topFourDevices.length,
          itemBuilder: (context, index) {
            final device = topFourDevices[index];

            return BlocProvider(
              create: (context) => getIt<UpdateStatusCubit>(),
              child: BlocConsumer<UpdateStatusCubit, UpdateStatusState>(
                listener: (context, state) {
                  state.maybeWhen(
                    failure: (message) {
                      CustomSnackBar.showError(context, message);
                    },
                    orElse: () {},
                  );
                },
                builder: (context, state) {
                  final bool isSwitchLoading = state.maybeWhen(
                    loading: () => true,
                    orElse: () => false,
                  );

                  return DeviceCard(
                    id: isLoading ? "loading_$index" : (device?.id ?? ""),
                    isLoading: isLoading || isSwitchLoading,
                    forHome: true,
                    title: isLoading
                        ? "Device Name"
                        : (device?.name.toString() ?? "").toTitleCase(),
                    consumption: isLoading
                        ? "0.0 kwh"
                        : "${_getConsumption(device)} kwh",
                    leftIcon: isLoading
                        ? ""
                        : (device?.category?.categoryIcon ?? ""),
                    rightIcon: AppIcons.bluetooth,
                    location: isLoading
                        ? "Location"
                        : (device?.location?.name ?? ""),
                    status: isLoading ? "OFF" : (device?.status ?? "OFF"),
                    onStatusChanged: isLoading
                        ? null
                        : (value) async {
                      final nextStatus = value ? "ON" : "OFF";

                      context
                          .read<HomeCubit>()
                          .updateDeviceStatusLocal(
                        device.id,
                        nextStatus,
                      );

                      context
                          .read<AllDevicesCubit>()
                          .updateDeviceStatusLocally(
                        device.id,
                        nextStatus,
                      );

                      await context
                          .read<UpdateStatusCubit>()
                          .emitUpdateDeviceStatus(
                        device.id,
                        nextStatus,
                      );
                    },
                    onTap: isLoading
                        ? null
                        : () {
                      context.push(
                        '${Routes.mainLayout}${Routes.deviceDetails}/${device.id}',
                      );
                    },
                  );
                },
              ),
            )
                .animate()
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
        );
      },
    );
  }

  double _getConsumption(dynamic device) {
    if (device == null) return 0.0;
    try {
      return (device.todayConsumption ?? device.lastReading?.todayConsumption ?? 0.0).toDouble();
    } catch (_) {
      return 0.0;
    }
  }
}
