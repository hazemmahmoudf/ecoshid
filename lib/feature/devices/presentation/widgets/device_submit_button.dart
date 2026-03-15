import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/utils/request_state.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../data/models/add_device_request.dart';
import '../../data/models/threshold_model.dart';
import '../../data/models/update_device_request.dart';
import '../../logic/category/category_cubit.dart';
import '../../logic/device/device_cubit.dart';
import '../../logic/device/device_state.dart';
import '../../logic/location/location_cubit.dart';

class DeviceSubmitButton extends StatelessWidget {
  const DeviceSubmitButton({super.key, required this.formKey, required this.deviceId,
    required this.deviceNameController, required this.descriptionController,
    required this.maxPowerController,required this.maxVoltageController,
    required this.minVoltageController, required this.maxCurrentController,
    required this.minCurrentController,
  });

  final GlobalKey<FormState> formKey;
  final String? deviceId;
  final TextEditingController deviceNameController;
  final TextEditingController descriptionController;
  final TextEditingController maxPowerController;
  final TextEditingController maxVoltageController;
  final TextEditingController minVoltageController;
  final TextEditingController maxCurrentController;
  final TextEditingController minCurrentController;

  ThresholdsModel _buildThresholds() => ThresholdsModel(
    maxVoltage: int.tryParse(maxVoltageController.text.trim()) ?? 0,
    minVoltage: int.tryParse(minVoltageController.text.trim()) ?? 0,
    maxCurrent: int.tryParse(maxCurrentController.text.trim()) ?? 0,
    minCurrent: int.tryParse(minCurrentController.text.trim()) ?? 0,
    maxPower: int.tryParse(maxPowerController.text.trim()) ?? 0,
  );

  Future<void> _onSubmit(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;
    
    final deviceCubit = context.read<DeviceCubit>();
    final locationId = context.read<LocationCubit>().state.selectedLocation?.id;
    final categoryId = context.read<CategoryCubit>().state.selectedCategory?.id;
    
    if (locationId == null || categoryId == null) {
      AppSnackBar.show(
        context,
        message: "Please select location and category",
        backgroundColor: AppColors.errorColor,
      );
      return;
    }

    final thresholds = _buildThresholds();
    
    if (deviceId == null) {
      await deviceCubit.createDevice(
        AddDeviceRequest(
          name: deviceNameController.text.trim(),
          categoryId: categoryId,
          thresholds: thresholds,
          description: descriptionController.text.trim(),
          locationId: locationId,
        ),
      );
    } else {
      await deviceCubit.updateDevice(
        deviceId!,
        UpdateDeviceRequest(
          name: deviceNameController.text.trim(),
          categoryId: categoryId,
          thresholds: thresholds,
          description: descriptionController.text.trim(),
          locationId: locationId,
        ),
      );
    }
  }

  void _handleStateChange(BuildContext context, DeviceState state) {
    if (state.createDeviceStatus == RequestState.success) {
      context.read<DeviceCubit>().resetCUDSStatus();
      context.pushReplacement(
        AppRouter.kSearchForSensors,
        extra: {"cubit": context.read<DeviceCubit>()},
      );
    }

    if (state.updateDeviceStatus == RequestState.success) {
      context.read<DeviceCubit>().resetCUDSStatus();
      
      context.pushReplacement(
        AppRouter.kMainLayout,
        extra: {"initialIndex": 3},
      );

      AppSnackBar.show(
        context,
        message: 'Device updated successfully.',
        backgroundColor: AppColors.primaryColor,
      );
    }

    if (state.createDeviceStatus == RequestState.failure ||
        state.updateDeviceStatus == RequestState.failure) {
      AppSnackBar.show(
        context,
        message: state.errorMessage.toString(),
        backgroundColor: AppColors.errorColor,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeviceCubit, DeviceState>(
      listenWhen: (prev, curr) =>
          prev.createDeviceStatus != curr.createDeviceStatus ||
          prev.updateDeviceStatus != curr.updateDeviceStatus,
      listener: (context, state) => _handleStateChange(context, state),
      builder: (context, state) {
        final isLoading = state.createDeviceStatus == RequestState.loading ||
            state.updateDeviceStatus == RequestState.loading;
        return CustomButton(
          isLoading: isLoading,
          onPressed: () => _onSubmit(context),
          child: Text(
            deviceId != null ? "Save Changes" : 'Continue',
            style: Theme.of(context).textTheme.labelLarge,
          ),
        );
      },
    );
  }
}
