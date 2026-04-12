import 'package:ecoshid/feature/devices/logic/category/category_state.dart';
import 'package:ecoshid/feature/devices/logic/location/location_cubit.dart';
import 'package:ecoshid/feature/devices/logic/location/location_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/models/device_model.dart';
import '../../logic/category/category_cubit.dart';
import '../../logic/device/device_cubit.dart';
import '../../logic/device/device_state.dart';
import 'device_basic_info_section.dart';
import 'device_submit_button.dart';
import 'device_thresholds_section.dart';

class DeviceForm extends StatefulWidget {
  const DeviceForm({super.key, required this.deviceId, this.device});
  final String? deviceId;
  final DeviceModel? device;

  @override
  State<DeviceForm> createState() => _DeviceFormState();
}

class _DeviceFormState extends State<DeviceForm> {
  late final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  // Controllers
  final _deviceNameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _maxPowerController = TextEditingController();
  final _maxVoltageController = TextEditingController();
  final _minVoltageController = TextEditingController();
  final _maxCurrentController = TextEditingController();
  final _minCurrentController = TextEditingController();

  // Focus nodes
  final _nameFocusNode = FocusNode();
  final _roomFocusNode = FocusNode();
  final _categoryFocusNode = FocusNode();
  final _maxPowerFocusNode = FocusNode();
  final _maxVoltageFocusNode = FocusNode();
  final _minVoltageFocusNode = FocusNode();
  final _maxCurrentFocusNode = FocusNode();
  final _minCurrentFocusNode = FocusNode();

  late CategoryCubit _categoryCubit;
  late LocationCubit _locationCubit;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      _categoryCubit = context.read<CategoryCubit>();
      _locationCubit = context.read<LocationCubit>();

      _loadInitialData();
    });
  }

  void _loadInitialData() {
    _categoryCubit.getCategories();
    _locationCubit.getLocations();

    if (widget.deviceId == null) {
      _categoryCubit.clearSelection();
      _locationCubit.clearSelection();
    } else {
      final deviceCubit = context.read<DeviceCubit>();
      if (widget.device != null && widget.device?.id == widget.deviceId) {
        _fillForm(widget.device!);
      } else {
        deviceCubit.getDeviceHealth(widget.deviceId!);
      }
    }
  }

  void _fillForm(DeviceModel device) {
    _deviceNameController.text = device.name;
    _descriptionController.text = device.description;
    _maxPowerController.text = (device.thresholds?.maxPower ?? 0).toString();
    _maxVoltageController.text = (device.thresholds?.maxVoltage ?? 0).toString();
    _minVoltageController.text = (device.thresholds?.minVoltage ?? 0).toString();
    _maxCurrentController.text = (device.thresholds?.maxCurrent ?? 0).toString();
    _minCurrentController.text = (device.thresholds?.minCurrent ?? 0).toString();
    _syncDropdowns(device);
  }

  void _syncDropdowns(DeviceModel device) {
    _trySelectCategory(device);
    _trySelectLocation(device);
  }

  void _trySelectCategory(DeviceModel device) {
    final categories = _categoryCubit.state.categories;
    if (categories.isEmpty) return;
    try {
      final match = categories.firstWhere((c) => c.id == device.category.id);
      _categoryCubit.selectCategory(match);
    } catch (_) {}
  }

  void _trySelectLocation(DeviceModel device) {
    final locations = _locationCubit.state.locations;
    if (locations.isEmpty) return;
    try {
      final match = locations.firstWhere((l) => l.id == device.location.id);
      _locationCubit.selectLocation(match);
    } catch (_) {}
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

    _nameFocusNode.dispose();
    _roomFocusNode.dispose();
    _categoryFocusNode.dispose();
    _maxPowerFocusNode.dispose();
    _maxVoltageFocusNode.dispose();
    _minVoltageFocusNode.dispose();
    _maxCurrentFocusNode.dispose();
    _minCurrentFocusNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<DeviceCubit, DeviceState>(
          listenWhen: (p, c) => p.device != c.device,
          listener: (_, state) {
            if (widget.deviceId != null && state.device != null) {
              _fillForm(state.device!);
            }
          },
        ),
        BlocListener<CategoryCubit, CategoryState>(
          listenWhen: (p, c) => p.categories != c.categories,
          listener: (context, _) {
            final device = context.read<DeviceCubit>().state.device;
            if (device != null && widget.deviceId != null) {
              _syncDropdowns(device);
            }
          },
        ),
        BlocListener<LocationCubit, LocationState>(
          listenWhen: (p, c) => p.locations != c.locations,
          listener: (context, _) {
            final device = context.read<DeviceCubit>().state.device;
            if (device != null && widget.deviceId != null) {
              _syncDropdowns(device);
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
              DeviceBasicInfoSection(
                deviceNameController: _deviceNameController,
                descriptionController: _descriptionController,
                nameFocusNode: _nameFocusNode,
                descriptionFocusNode: _roomFocusNode,
                maxPowerFocusNode: _maxPowerFocusNode,
              ),
              DeviceThresholdsSection(
                maxPowerController: _maxPowerController,
                maxVoltageController: _maxVoltageController,
                minVoltageController: _minVoltageController,
                maxCurrentController: _maxCurrentController,
                minCurrentController: _minCurrentController,
                maxPowerFocusNode: _maxPowerFocusNode,
                maxVoltageFocusNode: _maxVoltageFocusNode,
                minVoltageFocusNode: _minVoltageFocusNode,
                maxCurrentFocusNode: _maxCurrentFocusNode,
                minCurrentFocusNode: _minCurrentFocusNode,
              ),
              SizedBox(height: 40.h),
              // Submit button
              DeviceSubmitButton(
                formKey: _formKey,
                deviceId: widget.deviceId,
                deviceNameController: _deviceNameController,
                descriptionController: _descriptionController,
                maxPowerController: _maxPowerController,
                maxVoltageController: _maxVoltageController,
                minVoltageController: _minVoltageController,
                maxCurrentController: _maxCurrentController,
                minCurrentController: _minCurrentController,
              ),
              SizedBox(height: 100.h),
            ],
          ),
        ),
      ),
    );
  }
}
