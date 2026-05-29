import 'package:ecoshid/core/di/dependency_injection.dart';
import 'package:ecoshid/core/routing/routes.dart';
import 'package:ecoshid/core/shared/models/device_model.dart';
import 'package:ecoshid/core/widgets/custom_snackbar.dart';
import 'package:ecoshid/feature/admin/data/models/category_data.dart';
import 'package:ecoshid/feature/admin/data/models/location_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/utils/date_extensions.dart';
import '../../../../core/widgets/device_card.dart';
import '../../../../core/widgets/widget_failure.dart';
import '../../../device_details/logic/update_status/update_status_cubit.dart';
import '../../../device_details/logic/update_status/update_status_state.dart';
import '../../../home/logic/home/home_cubit.dart';
import '../../logic/all_devices/all_devices_cubit.dart';
import '../../logic/all_devices/all_devices_state.dart';

class DeviceGridSection extends StatelessWidget {
  const DeviceGridSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllDevicesCubit, AllDevicesState>(
      builder: (context, state) {
        return state.maybeWhen(
          success: (devices, _, _, _) {
            return _buildGrid(context, devices, false);
          },
          loading: () {
            return _buildGrid(context, List.filled(6, null), true);
          },
          error: (error) {
            return WidgetFailure(errorModel: error);
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }

  Widget _buildGrid(BuildContext context, List<dynamic> devices, bool isLoading) {
    final items = isLoading ? devicesLoading : devices;

    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = (constraints.maxWidth - 10.w) / 2;
        final itemHeight = 155.h;
        return GridView.builder(
          padding: EdgeInsets.only(bottom: 10.h),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),

          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10.w,
            mainAxisSpacing: 10.h,
            childAspectRatio: itemWidth / itemHeight,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final device = items[index];

            return BlocProvider(
              key: ValueKey(isLoading ? 'loading_$index' : device.id),
              create: (context) => getIt<UpdateStatusCubit>(),
              child: BlocConsumer<UpdateStatusCubit, UpdateStatusState>(
                listener: (context, state) {
                  state.maybeWhen(failure: (message) => CustomSnackBar.showError(context, message), orElse: () {});
                },
                builder: (context, state) {
                  final bool isSwitchLoading = state.maybeWhen(loading: () => true, orElse: () => false);

                  return Skeletonizer(
                    enabled: isLoading,
                    child: DeviceCard(
                      id: device.id,
                      isLoading: isLoading || isSwitchLoading,
                      title: device.name.toString().toTitleCase(),
                      consumption: "${(device.lastReading?.todayConsumption ?? 0).toDouble().toStringAsFixed(2)} kwh",
                      leftIcon: device.category.categoryIcon,
                      rightIcon: AppIcons.bluetooth,
                      location: device.location.name,
                      status: device.status,
                      onStatusChanged: (value) async {
                        final nextStatus = value ? "ON" : "OFF";

                        context.read<AllDevicesCubit>().updateDeviceStatusLocally(device.id, nextStatus);

                        try {
                          context.read<HomeCubit>().updateDeviceStatusLocal(device.id, nextStatus);
                        } catch (_) {}

                        await context.read<UpdateStatusCubit>().emitUpdateDeviceStatus(device.id, nextStatus);
                      },
                      onTap: () {
                        context.push('${Routes.mainLayout}${Routes.deviceDetails}/${device.id}');
                      },
                    ),
                  );
                },
              ),
            );
          },
        );
      });
  }
}

List<DeviceModel> devicesLoading = List.generate(
  4,
  (_) => DeviceModel(
    id: '',
    deviceId: '',
    name: 'device name',
    description: '',
    status: 'OFF',
    isOnline: true,
    userId: '',
    createdAt: '',
    updatedAt: '',
    location: LocationData(id: "", name: "", createdAt: "", updatedAt: "", version: 1),
    category: CategoryData(
      id: "",
      name: "name",
      categoryIcon: "",
      createdAt: "",
      updatedAt: "",
      version: 1,
    ),
  ),
);
