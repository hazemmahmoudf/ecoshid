import 'dart:ui';
import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/utils/request_state.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/loading_overlay.dart';
import '../../logic/device/device_cubit.dart';
import '../../logic/device/device_state.dart';
import '../widgets/device_details_body.dart';

class DeviceDetailsScreen extends StatefulWidget {
  const DeviceDetailsScreen({super.key, required this.deviceId, this.cubit});
  final String deviceId;
  final DeviceCubit? cubit;

  @override
  State<DeviceDetailsScreen> createState() => _DeviceDetailsScreenState();
}

class _DeviceDetailsScreenState extends State<DeviceDetailsScreen> {
  bool isActive = true;

  @override
  void initState() {
    super.initState();
    context.read<DeviceCubit>().clearCurrentDevice();
    context.read<DeviceCubit>().getDeviceById(widget.deviceId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeviceCubit, DeviceState>(
      listenWhen: (previous, current) =>
          previous.deleteDeviceStatus != current.deleteDeviceStatus ||
          previous.getDeviceStatus != current.getDeviceStatus,
      listener: (context, state) {
        if (state.deleteDeviceStatus == RequestState.success) {
          if (!context.mounted) return;
          context.read<DeviceCubit>().resetCUDSStatus();
          context.go(AppRouter.kMainLayout, extra: {"initialIndex": 3});

          AppSnackBar.show(
            context,
            message: 'Device deleted successfully.',
            backgroundColor: AppColors.primaryColor,
          );
        }

        if (state.deleteDeviceStatus == RequestState.failure) {
          AppSnackBar.show(
            context,
            message: state.errorMessage ?? 'Failed to delete device.',
            backgroundColor: AppColors.errorColor,
          );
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
                      isActive: isActive,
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
