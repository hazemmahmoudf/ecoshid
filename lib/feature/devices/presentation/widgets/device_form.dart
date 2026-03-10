import 'package:ecoshid/core/widgets/app_Text_field.dart';
import 'package:ecoshid/feature/devices/data/models/add_device_request.dart';
import 'package:ecoshid/feature/devices/data/models/category_model.dart';
import 'package:ecoshid/feature/devices/data/models/location_model.dart';
import 'package:ecoshid/feature/devices/data/models/threshold_model.dart';
import 'package:ecoshid/feature/devices/data/models/update_device_request.dart';
import 'package:ecoshid/feature/devices/logic/category/category_state.dart';
import 'package:ecoshid/feature/devices/logic/location/location_cubit.dart';
import 'package:ecoshid/feature/devices/logic/location/location_state.dart';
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
import '../../data/models/device_model.dart';
import '../../logic/category/category_cubit.dart';
import '../../logic/device/device_cubit.dart';
import '../../logic/device/device_state.dart';

class DeviceForm extends StatefulWidget {
  const DeviceForm({super.key, required this.deviceId, this.deviceCubit});
  final String? deviceId;
  final DeviceCubit? deviceCubit;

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

  late CategoryCubit _categoryCubit;
  late LocationCubit _locationCubit;

  @override
  void initState() {
    super.initState();
    _categoryCubit = context.read<CategoryCubit>();
    _locationCubit = context.read<LocationCubit>();
    _loadInitialData();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _categoryCubit = context.read<CategoryCubit>();
    _locationCubit = context.read<LocationCubit>();
  }

  void _loadInitialData() {
    final deviceCubit = context.read<DeviceCubit>();
    
    _categoryCubit.getCategories();
    _locationCubit.getLocations();

    if (widget.deviceId == null) {
      _categoryCubit.clearSelection();
      _locationCubit.clearSelection();
    } else {
      final device = deviceCubit.state.device;
      if (device != null && device.id == widget.deviceId) {
        _fillForm(device);
      } else {
        deviceCubit.getDeviceById(widget.deviceId!);
      }
    }
  }

  void _fillForm(DeviceModel device) {
    _deviceNameController.text = device.name;
    _descriptionController.text = device.description;
    _maxPowerController.text = device.thresholds.maxPower.toString();
    _maxVoltageController.text = device.thresholds.maxVoltage.toString();
    _minVoltageController.text = device.thresholds.minVoltage.toString();
    _maxCurrentController.text = device.thresholds.maxCurrent.toString();
    _minCurrentController.text = device.thresholds.minCurrent.toString();

    _updateDropdowns(device);
  }

  void _updateDropdowns(DeviceModel device) {
    if (_categoryCubit.state.categories.isNotEmpty) {
      try {
        final selectedCategory = _categoryCubit.state.categories.firstWhere(
          (c) => c.id == device.category.id,
        );
        _categoryCubit.selectCategory(selectedCategory);
      } catch (_) {}
    }

    if (_locationCubit.state.locations.isNotEmpty) {
      try {
        final selectedLocation = _locationCubit.state.locations.firstWhere(
          (l) => l.id == device.location.id,
        );
        _locationCubit.selectLocation(selectedLocation);
      } catch (_) {}
    }
  }

  @override
  void dispose() {
    _categoryCubit.clearSelection();
    _locationCubit.clearSelection();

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
        BlocListener<DeviceCubit, DeviceState>(
          listenWhen: (p, c) => p.device != c.device,
          listener: (context, state) {
            if (widget.deviceId != null && state.device != null) {
              _fillForm(state.device!);
            }
          },
        ),
        BlocListener<CategoryCubit, CategoryState>(
          listenWhen: (p, c) =>
              p.categories != c.categories ||
              p.selectedCategory != c.selectedCategory,
          listener: (context, state) {
            final device = context.read<DeviceCubit>().state.device;
            if (device != null && widget.deviceId != null) {
              _updateDropdowns(device);
            }
          },
        ),
        BlocListener<LocationCubit, LocationState>(
          listenWhen: (p, c) =>
              p.locations != c.locations ||
              p.selectedLocation != c.selectedLocation,
          listener: (context, state) {
            final device = context.read<DeviceCubit>().state.device;
            if (device != null && widget.deviceId != null) {
              _updateDropdowns(device);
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
                label: 'Device Name',
                hint: 'Enter device name',
                controller: _deviceNameController,
                focusNode: nameFocusNode,
                validator: (value) =>
                    Validators.validateRequired(value, "device name"),
                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(roomFocusNode);
                },
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: "Description",
                hint: "Enter device description...",
                maxLines: 3,
                keyboardType: TextInputType.multiline,
                controller: _descriptionController,
                validator: (value) =>
                    Validators.validateRequired(value, "description"),
              ),
              const SizedBox(height: 16),

              // Location Dropdown
              BlocBuilder<LocationCubit, LocationState>(
                builder: (context, state) {
                  return CustomDropdownField<LocationModel>(
                    label: "Location",
                    items: state.locations.toList(),
                    hint: "Select location",
                    value: state.selectedLocation,
                    itemLabel: (location) => location.name,
                    onChanged: (location) {
                      if (location == null) return;
                      context.read<LocationCubit>().selectLocation(location);
                      FocusScope.of(context).requestFocus(categoryFocusNode);
                    },
                  );
                },
              ),
              const SizedBox(height: 16),

              // Category Dropdown
              BlocBuilder<CategoryCubit, CategoryState>(
                builder: (context, state) {
                  return CustomDropdownField<CategoryModel>(
                    hint: "Select category",
                    label: "Category",
                    items: state.categories.toList(),
                    value: state.selectedCategory,
                    itemLabel: (category) => category.name,
                    onChanged: (category) {
                      if (category == null) return;
                      context.read<CategoryCubit>().selectCategory(category);
                      FocusScope.of(context).requestFocus(maxPowerFocusNode);
                    },
                  );
                },
              ),
              const SizedBox(height: 16),

              // Threshold fields
              AppTextField(
                textInputAction: TextInputAction.next,
                focusNode: maxPowerFocusNode,
                label: "Max Power",
                hint: "Enter max power",
                keyboardType: TextInputType.number,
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
                      label: 'Max Voltage',
                      hint: "Enter max voltage",
                      keyboardType: TextInputType.number,
                      controller: _maxVoltageController,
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
                      label: 'Min Voltage',
                      hint: "Enter min voltage",
                      keyboardType: TextInputType.number,
                      controller: _minVoltageController,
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
                      label: 'Max Current',
                      hint: "Enter max current",
                      keyboardType: TextInputType.number,
                      controller: _maxCurrentController,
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
                      hint: "Enter min current",
                      keyboardType: TextInputType.number,
                      controller: _minCurrentController,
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

              // Submit button
              BlocConsumer<DeviceCubit, DeviceState>(
                listenWhen: (previous, current) =>
                    previous.createDeviceStatus != current.createDeviceStatus ||
                    previous.updateDeviceStatus != current.updateDeviceStatus,
                listener: (context, state) async {
                  if (state.createDeviceStatus == RequestState.success ||
                      state.updateDeviceStatus == RequestState.success) {
                    context.read<DeviceCubit>().resetCUDSStatus();
                    context.pushReplacement(
                      AppRouter.kSearchForSensors,
                      extra: {"cubit": context.read<DeviceCubit>()},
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
                },
                builder: (context, state) {
                  return CustomButton(
                    isLoading:
                        state.createDeviceStatus == RequestState.loading ||
                        state.updateDeviceStatus == RequestState.loading,
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final deviceCubit = context.read<DeviceCubit>();
                        final locationCubit = context.read<LocationCubit>();
                        final categoryCubit = context.read<CategoryCubit>();

                        final locationId =
                            locationCubit.state.selectedLocation?.id;
                        final categoryId =
                            categoryCubit.state.selectedCategory?.id;

                        if (locationId == null || categoryId == null) {
                          AppSnackBar.show(
                            context,
                            message: "Please select location and category",
                            backgroundColor: AppColors.errorColor,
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
                          await deviceCubit.createDevice(
                            AddDeviceRequest(
                              name: _deviceNameController.text.trim(),
                              categoryId: categoryId,
                              thresholds: thresholds,
                              description: _descriptionController.text.trim(),
                              locationId: locationId,
                            ),
                          );
                        } else {
                          await deviceCubit.updateDevice(
                            widget.deviceId!,
                            UpdateDeviceRequest(
                              name: _deviceNameController.text.trim(),
                              categoryId: categoryId,
                              thresholds: thresholds,
                              description: _descriptionController.text.trim(),
                              locationId: locationId,
                            ),
                          );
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
