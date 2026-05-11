import 'package:ecoshid/core/di/dependency_injection.dart';
import 'package:ecoshid/core/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/routing/app_router.dart';
import '../../../all_devices/logic/all_devices/all_devices_cubit.dart';
import '../../../device_details/logic/update_status/update_status_cubit.dart';
import '../../../device_details/logic/update_status/update_status_state.dart';
import '../../../../core/widgets/device_card.dart';
import '../../logic/home/home_cubit.dart';

class DeviceCardListView extends StatelessWidget {
  final List<dynamic> devices;

  const DeviceCardListView({super.key, required this.devices});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;
    final double cardWidth = width * 0.4;
    final double cardHeight = height * 0.23;
    final double cardAspectRatio = cardWidth / cardHeight;

    // Sort devices by consumption descending and take top 4
    final displayedDevices = List<dynamic>.from(devices);
    displayedDevices.sort((a, b) => _getConsumption(b).compareTo(_getConsumption(a)));
    final topFourDevices = displayedDevices.take(4).toList();

    return BlocProvider(
      create: (context) => getIt<UpdateStatusCubit>(),
      child: BlocListener<UpdateStatusCubit, UpdateStatusState>(
        listener: (context, state) {
          state.whenOrNull(
            loading: () => EasyLoading.show(maskType: EasyLoadingMaskType.black),
            success: () => EasyLoading.dismiss(),
            failure: (message) {
              EasyLoading.dismiss();
              CustomSnackBar.showError(context, message);
            },
          );
        },
        child: GridView.builder(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10.w,
            mainAxisSpacing: 10.h,
            childAspectRatio: cardAspectRatio,
          ),
          itemCount: topFourDevices.length,
          itemBuilder: (context, index) {
            final device = topFourDevices[index];
            final bool isLoading = device == null;

            return Builder(
              builder: (providerContext) {
                return DeviceCard(
                      id: isLoading ? 'loading_$index' : device.id,
                      isLoading: isLoading,
                      forHome: true,
                      title: isLoading ? 'Device Name' : device.name,
                      consumption: isLoading ? '0.0 kwh' : "${_getConsumption(device)} kwh",
                      leftIcon: isLoading ? "" : (device.category?.categoryIcon ?? ""),
                      rightIcon: AppIcons.bluetooth,
                      location: isLoading ? "Room Name" : (device.location?.name ?? ""),
                      status: isLoading ? "OFF" : device.status,
                      onStatusChanged: isLoading
                          ? null
                          : (value) async {
                              final nextStatus = value ? "ON" : "OFF";

                              await providerContext.read<UpdateStatusCubit>().emitUpdateDeviceStatus(
                                device.id,
                                nextStatus,
                              );

                              if (providerContext.mounted) {
                                context.read<HomeCubit>().updateDeviceStatusLocal(device.id, nextStatus);

                                context.read<AllDevicesCubit>().updateDeviceStatusLocally(device.id, nextStatus);
                              }
                            },
                      onTap: isLoading
                          ? null
                          : () {
                              context.push('${AppRouter.kMainLayout}${AppRouter.kDeviceDetails}/${device.id}');
                            },
                    )
                    .animate()
                    .fadeIn(delay: (100 * (index % 6)).ms, duration: 500.ms)
                    .slideY(begin: 0.3, end: 0, curve: Curves.easeOutQuad, delay: (100 * (index % 6)).ms);
              },
            );
          },
        ),
      ),
    );
  }

  double _getConsumption(dynamic device) {
    if (device == null) return 0.0;

    try {
      if (device.todayConsumption != null) {
        return (device.todayConsumption as num).toDouble();
      }

      return (device.lastReading?.todayConsumption ?? 0.0).toDouble();
    } catch (_) {}

    return 0.0;
  }
}
