import 'dart:ui';
import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/utils/request_state.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/custom_snackbar.dart';
import '../../../../core/widgets/loading_overlay.dart';
import '../../logic/device/device_cubit.dart';
import '../../logic/device/device_state.dart';
import '../widgets/device_details_body.dart';

class DeviceDetailsScreen extends StatefulWidget {
  const DeviceDetailsScreen({super.key, required this.deviceId});
  final String deviceId;

  @override
  State<DeviceDetailsScreen> createState() => _DeviceDetailsScreenState();
}

class _DeviceDetailsScreenState extends State<DeviceDetailsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<DeviceCubit>().getDeviceRecommendation(widget.deviceId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeviceCubit, DeviceState>(
      listenWhen: (previous, current) =>
          previous.deleteDeviceStatus != current.deleteDeviceStatus ||
          previous.getDeviceStatus != current.getDeviceStatus ||
          previous.devicePowerStatusById[widget.deviceId] != current.devicePowerStatusById[widget.deviceId],
      listener: (context, state) {
        if (state.deleteDeviceStatus == RequestState.success) {
          if (!context.mounted) return;
          context.read<DeviceCubit>().resetCUDSStatus();
          context.go(AppRouter.kMainLayout, extra: {"initialIndex": 3});
          CustomSnackBar.showSuccess(context, "Device deleted successfully");
        }

        if (state.deleteDeviceStatus == RequestState.failure) {
          CustomSnackBar.showError(context, "Failed to delete device");
          context.read<DeviceCubit>().resetCUDSStatus();
        }

        if (state.devicePowerStatusById[widget.deviceId] == RequestState.failure) {
          CustomSnackBar.showError(context,  "Failed to update device status");
          context.read<DeviceCubit>().resetCUDSStatus(); 
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Stack(
            children: [
              AppBackground(
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 24, right: 16, left: 16),
                    child: DeviceDetailsBody(
                      id: widget.deviceId,
                    ),
                  ),
                ),
              ),
              if (state.deleteDeviceStatus == RequestState.loading)
                Positioned.fill(
                  child: Container(
                    color: Colors.black.withValues(alpha: 0.3),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: const Center(
                        child: LoadingOverlay(message: 'Deleting Device...'),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
