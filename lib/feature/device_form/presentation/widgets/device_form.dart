import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/shared/models/device_model.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../logic/device_form/device_form_cubit.dart';
import '../../logic/device_form/device_form_state.dart';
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
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _deviceNameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _maxPowerController;
  late final TextEditingController _maxVoltageController;
  late final TextEditingController _minVoltageController;
  late final TextEditingController _maxCurrentController;
  late final TextEditingController _minCurrentController;

  final _nameFocusNode = FocusNode();
  final _descriptionFocusNode = FocusNode();
  final _maxPowerFocusNode = FocusNode();
  final _maxVoltageFocusNode = FocusNode();
  final _minVoltageFocusNode = FocusNode();
  final _maxCurrentFocusNode = FocusNode();
  final _minCurrentFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    final device = widget.device;

    _deviceNameController = TextEditingController(text: device?.name ?? '');

    _descriptionController = TextEditingController(text: device?.description ?? '');

    _maxPowerController = TextEditingController(text: device?.thresholds?.maxPower.toString() ?? '');

    _maxVoltageController = TextEditingController(text: device?.thresholds?.maxVoltage.toString() ?? '');

    _minVoltageController = TextEditingController(text: device?.thresholds?.minVoltage.toString() ?? '');

    _maxCurrentController = TextEditingController(text: device?.thresholds?.maxCurrent.toString() ?? '');

    _minCurrentController = TextEditingController(text: device?.thresholds?.minCurrent.toString() ?? '');

    if (device != null) {
      final cubit = context.read<DeviceFormCubit>();
      cubit.selectCategory(device.category);
      cubit.selectLocation(device.location);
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
    _nameFocusNode.dispose();
    _descriptionFocusNode.dispose();
    _maxPowerFocusNode.dispose();
    _maxVoltageFocusNode.dispose();
    _minVoltageFocusNode.dispose();
    _maxCurrentFocusNode.dispose();
    _minCurrentFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceFormCubit, DeviceFormState>(
      builder: (context, state) {
        return Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  CustomAppBar(label: widget.deviceId != null ? "Update Device" : "Add New Device"),
                  SizedBox(height: 30.h),
                  DeviceBasicInfoSection(
                    deviceNameController: _deviceNameController,
                    descriptionController: _descriptionController,
                    nameFocusNode: _nameFocusNode,
                    descriptionFocusNode: _descriptionFocusNode,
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

                  const SizedBox(height: 40),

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
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
