import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_loader.dart';
import 'package:ecoshid/core/widgets/custom_snackbar.dart';
import 'package:ecoshid/core/widgets/widget_failure.dart';
import 'package:ecoshid/feature/device_details/logic/delete_device/delete_device_cubit.dart';
import 'package:ecoshid/feature/device_details/logic/delete_device/delete_device_state.dart';
import 'package:ecoshid/feature/device_details/logic/update_status/update_status_cubit.dart';
import 'package:ecoshid/feature/device_details/logic/update_status/update_status_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/dependency_injection.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../logic/device_details/device_details_cubit.dart';
import '../../logic/device_details/device_details_state.dart';
import '../widget/build_details_content.dart';

class DeviceDetailsScreen extends StatelessWidget {
  const DeviceDetailsScreen({super.key, required this.deviceId});
  final String deviceId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<DeviceDetailsCubit>()..getDeviceDetails(deviceId)),
        BlocProvider(create: (_) => getIt<DeleteDeviceCubit>()),
        BlocProvider(create: (_) => getIt<UpdateStatusCubit>()),
      ],
      child: MultiBlocListener(
        listeners: _buildListeners(),
        child: Scaffold(
          body: AppBackground(
            child: SafeArea(
              child: BlocBuilder<DeviceDetailsCubit, DeviceDetailsState>(
                builder: (context, state) {
                  return state.maybeWhen(
                    loading: () => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            CustomAppBar(label: 'Device Details'),
                            Skeletonizer(
                              enabled: true,
                              child: BuildDetailsContent(
                                isLoading: true,
                                deviceId: deviceId,
                                analyzeReading: [],
                                recommendation: "",
                                health: null,
                                device: null,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    success: (device, health, analyzeReading, recommendation) =>
                        RefreshIndicator(
                          color: AppColors.kColor,
                          onRefresh: () async {
                            context.read<DeviceDetailsCubit>().getDeviceDetails(deviceId);
                          },
                          child: SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: Column(
                                children: [
                                  CustomAppBar(label: 'Device Details'),

                                  BuildDetailsContent(
                                    isLoading: false,
                                    deviceId: deviceId,
                                    analyzeReading: analyzeReading,
                                    recommendation: recommendation,
                                    health: health,
                                    device: device,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    error: (errorModel) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          const CustomAppBar(label: 'Device Details'),
                          const SizedBox(height: 16),
                          WidgetFailure(
                            errorModel: errorModel,
                            onRetry: () => context.read<DeviceDetailsCubit>().getDeviceDetails(deviceId),
                          ),
                        ],
                      ),
                    ),
                    orElse: () => const SizedBox.shrink(),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<BlocListener> _buildListeners() {
    return [
      BlocListener<DeleteDeviceCubit, DeleteDeviceState>(
        listener: (context, state) {
          state.whenOrNull(
            loading: () => CustomLoader.show(context),
            success: (message) {
              CustomLoader.dismiss();
              CustomSnackBar.showSuccess(context, message);
              context.pop();
            },
            error: (message) {
              CustomLoader.dismiss();
              CustomSnackBar.showError(context, message);
            },
          );
        },
      ),

      BlocListener<UpdateStatusCubit, UpdateStatusState>(
        listener: (context, state) {
          state.whenOrNull(
            success: () {
              CustomLoader.dismiss();
              final cubit = context.read<DeviceDetailsCubit>();
              cubit.state.whenOrNull(
                success: (device, health, analyzeReading, recommendation) {
                  final newStatus = device?.status == "ON" ? "OFF" : "ON";
                  cubit.updateStatusLocally(newStatus);
                },
              );
            },
            failure: (message) {
              CustomLoader.dismiss();
              CustomSnackBar.showError(context, message);
            },
          );
        },
      ),
    ];
  }
}
