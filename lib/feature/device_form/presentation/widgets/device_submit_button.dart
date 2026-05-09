import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/shared/models/threshold_model.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_snackbar.dart';

import '../../../../core/widgets/error_text.dart';
import '../../../all_devices/logic/all_devices/all_devices_cubit.dart';
import '../../data/models/add_device_request.dart';
import '../../data/models/update_device_request.dart';

import '../../logic/device_form/device_form_cubit.dart';
import '../../logic/device_form/device_form_state.dart';

class DeviceSubmitButton extends StatelessWidget {
  const DeviceSubmitButton({
    super.key,
    required this.formKey,
    required this.deviceId,
    required this.deviceNameController,
    required this.descriptionController,
    required this.maxPowerController,
    required this.maxVoltageController,
    required this.minVoltageController,
    required this.maxCurrentController,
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

  ThresholdsModel _buildThresholds() {
    return ThresholdsModel(
      maxVoltage: int.tryParse(maxVoltageController.text.trim()) ?? 0,
      minVoltage: int.tryParse(minVoltageController.text.trim()) ?? 0,
      maxCurrent: int.tryParse(maxCurrentController.text.trim()) ?? 0,
      minCurrent: int.tryParse(minCurrentController.text.trim()) ?? 0,
      maxPower: int.tryParse(maxPowerController.text.trim()) ?? 0,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeviceFormCubit, DeviceFormState>(
      listener: (context, state) {
        if (state.isSuccess) {
          if (deviceId == null) {
            context.pushReplacement("${AppRouter.kMainLayout}${AppRouter.kSearchForSensors}");
          } else {
            context.go(AppRouter.kMainLayout, extra: {'initialIndex': 3});
            CustomSnackBar.showSuccess(context, "Device updated successfully");
          }
        }

      },

      builder: (context, state) {
        final isLoading = state.isLoading;

        return Column(
          children: [
            CustomButton(
              isLoading: isLoading,
              onPressed: () {
                if (!formKey.currentState!.validate()) return;
                if (state.selectedCategory == null || state.selectedLocation == null) {
                  CustomSnackBar.showError(context, "Please select category & location");
                  return;
                }

                final cubit = context.read<DeviceFormCubit>();

                final request = AddDeviceRequest(
                  name: deviceNameController.text.trim(),
                  description: descriptionController.text.trim(),
                  categoryId: state.selectedCategory!.id,
                  locationId: state.selectedLocation!.id,
                  thresholds: _buildThresholds(),
                );

                final updateRequest = UpdateDeviceRequest(
                  name: deviceNameController.text.trim(),
                  description: descriptionController.text.trim(),
                  categoryId: state.selectedCategory!.id,
                  locationId: state.selectedLocation!.id,
                  thresholds: _buildThresholds(),
                );

                cubit.submit(
                  isUpdate: deviceId != null,
                  deviceId: deviceId,
                  addRequest: request,
                  updateRequest: updateRequest,
                );
              },

              child: Text(deviceId == null ? "Continue" : "Save Changes", style: Theme.of(context).textTheme.titleMedium),
            ),
            Gap(12.h),
            if (state.errorMessage != null)
              ErrorText(message: state.errorMessage!),
          ],
        );
      },
    );
  }
}
