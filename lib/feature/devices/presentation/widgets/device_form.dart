import 'package:ecoshid/core/widgets/app_Text_field.dart';
import 'package:ecoshid/feature/devices/data/models/add_device_request.dart';
import 'package:ecoshid/feature/devices/data/models/category_model.dart';
import 'package:ecoshid/feature/devices/data/models/location_model.dart';
import 'package:ecoshid/feature/devices/data/models/threshold_model.dart';
import 'package:ecoshid/feature/devices/data/models/update_device_request.dart';
import 'package:ecoshid/feature/devices/logic/device_cubit/device_cubit.dart';
import 'package:ecoshid/feature/devices/presentation/widgets/custom_drop_down_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/utils/request_state.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../logic/device_cubit/device_state.dart';

class DeviceForm extends StatefulWidget {
  const DeviceForm({super.key, required this.deviceId});
  final String? deviceId;

  @override
  State<DeviceForm> createState() => _DeviceFormState();
}

class _DeviceFormState extends State<DeviceForm> {
  late final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final _deviceNameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _maxPowerController = TextEditingController();
  final _maxVoltageController = TextEditingController();
  final _minVoltageController = TextEditingController();
  final _maxCurrentController = TextEditingController();
  final _minCurrentController = TextEditingController();
  final nameFocusNode = FocusNode();
  final roomFocusNode = FocusNode();
  final categoryFocusNode = FocusNode();
  final maxPowerFocusNode = FocusNode();
  final maxVoltageFocusNode = FocusNode();
  final minVoltageFocusNode = FocusNode();
  final maxCurrentFocusNode = FocusNode();
  final minCurrentFocusNode = FocusNode();
  @override
  void initState() {
    super.initState();

    final cubit = context.read<DeviceCubit>();
    cubit.resetDeviceRequestStates();

    if (widget.deviceId != null) {
      cubit.getDeviceById(widget.deviceId!);
    }
  }

  @override
  void dispose() {
    _deviceNameController.dispose();
    _descriptionController.dispose();
    _maxPowerController.dispose();
    _maxVoltageController.dispose();
    _minVoltageController.dispose();
    _maxCurrentController.dispose();
    _minCurrentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        /// تحميل بيانات الجهاز
        BlocListener<DeviceCubit, DeviceState>(
          listenWhen: (p, c) => p.device != c.device,
          listener: (context, state) {
            final device = state.device;

            if (device != null && widget.deviceId != null) {
              _deviceNameController.text = device.name;
              _descriptionController.text = device.description;

              _maxPowerController.text = device.thresholds.maxPower.toString();
              _maxVoltageController.text = device.thresholds.maxVoltage
                  .toString();
              _minVoltageController.text = device.thresholds.minVoltage
                  .toString();
              _maxCurrentController.text = device.thresholds.maxCurrent
                  .toString();
              _minCurrentController.text = device.thresholds.minCurrent
                  .toString();

              context.read<DeviceCubit>().selectCategory(device.categoryId);

              context.read<DeviceCubit>().selectLocation(device.locationId);
            }
          },
        ),
      ],
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextField(
                label: 'device name',
                hint: 'enter device name',
                controller: _deviceNameController,
                focusNode: nameFocusNode,
                validator: (value) =>
                    Validators.validateRequired(value, "device name"),
                onFieldSubmitted: (value) {
                  FocusScope.of(context).requestFocus(roomFocusNode);
                },
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: "description",
                hint: "Enter device description...",
                maxLines: 3,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.newline,
                controller: _descriptionController,
                validator: (value) =>
                    Validators.validateRequired(value, "description"),
              ),
              const SizedBox(height: 16),

              BlocSelector<DeviceCubit, DeviceState, List<LocationModel>>(
                selector: (state) => state.allLocations,
                builder: (context, allLocations) {
                  final cubit = context.read<DeviceCubit>();
                  final Map<String, String> locationMap = {
                    for (var c in allLocations) c.name: c.id,
                  };
                  return CustomDropdownField(
                    focusNode: roomFocusNode,
                    value: context
                        .read<DeviceCubit>()
                        .state
                        .selectedLocationName,
                    onChanged: (selectLocation) {
                      final id = locationMap[selectLocation];
                      if (id != null) {
                        cubit.selectLocation(id);
                        FocusScope.of(context).requestFocus(categoryFocusNode);
                      }
                    },
                    validator: (value) =>
                        Validators.validateRequired(value, "select location"),
                    label: 'select location',
                    hint: 'location',
                    items: locationMap.keys.toList(),
                    dropdownColor: AppColors.backGroundColor,
                  );
                },
              ),
              const SizedBox(height: 16),
              BlocSelector<DeviceCubit, DeviceState, List<CategoryModel>>(
                selector: (state) => state.allCategories,
                builder: (context, allCategories) {
                  final cubit = context.read<DeviceCubit>();
                  final Map<String, String> categoryMap = {
                    for (var c in allCategories) c.name: c.id,
                  };
                  return CustomDropdownField(
                    focusNode: categoryFocusNode,
                    label: 'Select Category',
                    hint: 'Category',
                    items: categoryMap.keys.toList(),
                    value: context
                        .read<DeviceCubit>()
                        .state
                        .selectedCategoryName,
                    onChanged: (selectedName) {
                      final id = categoryMap[selectedName];
                      if (id != null) {
                        cubit.selectCategory(id);
                        FocusScope.of(context).requestFocus(maxPowerFocusNode);
                      }
                    },
                    validator: (value) =>
                        Validators.validateRequired(value, "Select Category"),
                    dropdownColor: AppColors.backGroundColor,
                  );
                },
              ),
              const SizedBox(height: 16),
              AppTextField(
                textInputAction: TextInputAction.next,
                focusNode: maxPowerFocusNode,
                onFieldSubmitted: (value) {
                  FocusScope.of(context).requestFocus(maxVoltageFocusNode);
                },

                label: "max power",
                keyboardType: TextInputType.number,
                hint: "enter max power",
                controller: _maxPowerController,
                validator: (value) =>
                    Validators.validateRequired(value, "max power"),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      textInputAction: TextInputAction.next,
                      focusNode: maxVoltageFocusNode,
                      onFieldSubmitted: (value) {
                        FocusScope.of(
                          context,
                        ).requestFocus(minVoltageFocusNode);
                      },

                      label: 'Max Voltage',
                      keyboardType: TextInputType.number,
                      controller: _maxVoltageController,
                      hint: 'max Voltage',
                      validator: (value) => Validators.validateMaxMin(
                        value,
                        _minVoltageController.text,
                        true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: AppTextField(
                      textInputAction: TextInputAction.next,
                      focusNode: minVoltageFocusNode,
                      onFieldSubmitted: (value) {
                        FocusScope.of(
                          context,
                        ).requestFocus(maxCurrentFocusNode);
                      },
                      label: 'Min Voltage',
                      keyboardType: TextInputType.number,
                      controller: _minVoltageController,
                      hint: 'min voltage',
                      validator: (value) => Validators.validateMaxMin(
                        value,
                        _maxVoltageController.text,
                        false,
                      ),
                    ),
                  ),
                ],
              ),

              const Gap(16),
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      focusNode: maxCurrentFocusNode,
                      textInputAction: TextInputAction.next,
                      onFieldSubmitted: (value) {
                        FocusScope.of(
                          context,
                        ).requestFocus(minCurrentFocusNode);
                      },
                      label: 'Max Current',
                      keyboardType: TextInputType.number,
                      controller: _maxCurrentController,
                      hint: 'max current',
                      validator: (value) => Validators.validateMaxMin(
                        value,
                        _minCurrentController.text,
                        true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: AppTextField(
                      textInputAction: TextInputAction.done,
                      focusNode: minCurrentFocusNode,
                      label: 'Min Current',
                      keyboardType: TextInputType.number,
                      controller: _minCurrentController,
                      hint: 'min current',
                      validator: (value) => Validators.validateMaxMin(
                        value,
                        _maxCurrentController.text,
                        false,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 40.h),
              BlocConsumer<DeviceCubit, DeviceState>(
                listener: (context, state) {
                  if (state.createDeviceState == RequestState.failure ) {
                    AppSnackBar.show(
                      context,
                      message: state.errorMessageCreateDevice.toString(),
                      backgroundColor: AppColors.errorColor,
                    );
                  }
                  if(
                  state.updateDeviceState == RequestState.failure){
                    AppSnackBar.show(
                      context,
                      message: state.errorMessageUpdateDevice.toString(),
                      backgroundColor: AppColors.errorColor,
                    );
                  }
                },
                builder: (context, state) {
                  return CustomButton(
                    isLoading:
                        state.createDeviceState == RequestState.loading ||
                        state.updateDeviceState == RequestState.loading,
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final cubit = context.read<DeviceCubit>();
                        final currentState =
                            cubit.state; // خد نسخة من الحالة الحالية

                        if (currentState.selectedCategoryId == null ||
                            currentState.selectedLocationId == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Please select category and location",
                              ),
                            ),
                          );
                          return;
                        }

                        final thresholds = ThresholdsModel(
                          maxVoltage:
                              int.tryParse(_maxVoltageController.text.trim()) ??
                              0,
                          minVoltage:
                              int.tryParse(_minVoltageController.text.trim()) ??
                              0,
                          maxCurrent:
                              int.tryParse(_maxCurrentController.text.trim()) ??
                              0,
                          minCurrent:
                              int.tryParse(_minCurrentController.text.trim()) ??
                              0,
                          maxPower:
                              int.tryParse(_maxPowerController.text.trim()) ??
                              0,
                        );

                        if (widget.deviceId == null) {
                          await cubit.createDevice(
                            AddDeviceRequest(
                              name: _deviceNameController.text.trim(),
                              categoryId: currentState.selectedCategoryId!,
                              thresholds: thresholds,
                              description: _descriptionController.text.trim(),
                              locationId: currentState.selectedLocationId!,
                            ),
                          );
                        } else {
                          await cubit.updateDevice(
                            widget.deviceId!,
                            UpdateDeviceRequest(
                              name: _deviceNameController.text.trim(),
                              categoryId: currentState.selectedCategoryId!,
                              thresholds: thresholds,
                              description: _descriptionController.text.trim(),
                              locationId: currentState.selectedLocationId!,
                            ),
                          );
                        }

                        if (cubit.state.createDeviceState ==
                                RequestState.success ||
                            cubit.state.updateDeviceState ==
                                RequestState.success) {
                          await cubit.getDevices();
                          context.pushReplacement(AppRouter.kSearchForSensors);
                        }
                      }
                    },
                    child: Text(
                      'Continue',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  );
                },
              ),
              SizedBox(height: 100.h),
            ],
          ),
        ),
      ),
    );
  }
}
