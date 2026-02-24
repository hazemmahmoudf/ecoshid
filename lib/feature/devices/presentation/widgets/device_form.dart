import 'package:ecoshid/feature/devices/data/models/add_device_request.dart';
import 'package:ecoshid/feature/devices/logic/device_cubit/device_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/utils/enums.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../data/models/device_model.dart';
import '../../logic/device_cubit/device_state.dart';
import 'labeled_dropdown_field.dart';

class DeviceForm extends StatefulWidget {
  const DeviceForm({super.key, required this.deviceId});
  final String? deviceId;

  @override
  State<DeviceForm> createState() => _DeviceFormState();
}

class _DeviceFormState extends State<DeviceForm> {
  late final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final _deviceNameController = TextEditingController();
  final _locationController = TextEditingController();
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
  // @override
  // void initState() {
  //   super.initState();
  //   context.read<DeviceCubit>().getCategories();
  //   if (widget.deviceId != null) {
  //     _loadDeviceData();
  //   }
  // }
  bool _isInit = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInit) {
      final cubit = context.read<DeviceCubit>();

      cubit.getCategories();

      if (widget.deviceId != null) {
        _loadDeviceData();
      }

      _isInit = true;
    }
  }

  final Color darkFill = const Color(0xFF121212);
  final Color labelColor = const Color(0xFFBDBDBD);
  final Color textColor = Colors.white;

  @override
  void dispose() {
    _deviceNameController.dispose();
    _maxPowerController.dispose();
    _maxVoltageController.dispose();
    _minVoltageController.dispose();
    _maxCurrentController.dispose();
    _minCurrentController.dispose();
    super.dispose();
  }

  Future<void> _loadDeviceData() async {
    final cubit = context.read<DeviceCubit>();
    await cubit.getDeviceById(widget.deviceId!);

    final device = cubit.state.device;
    if (device != null) {
      _deviceNameController.text = device.name;
      _locationController.text = device.location;
      _maxPowerController.text = device.thresholds.maxPower.toString();
      _maxVoltageController.text = device.thresholds.maxVoltage.toString();
      _minVoltageController.text = device.thresholds.minVoltage.toString();
      _maxCurrentController.text = device.thresholds.maxCurrent.toString();
      _minCurrentController.text = device.thresholds.minCurrent.toString();

      if (cubit.state.categories.isNotEmpty) {
        final catName = cubit.state.categories
            .firstWhere((c) => c.id == device.categoryId)
            .name;
        cubit.selectCategory(device.categoryId, catName);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            appTextField(
              label: 'device name',
              hint: 'enter device name',
              context: context,
              controller: _deviceNameController,
              focusNode: nameFocusNode,
              validator: (value) =>
                  Validators.validateValue(value, "please enter device name"),
              onFieldSubmitted: (value) {
                FocusScope.of(context).requestFocus(roomFocusNode);
              },
            ),
            const SizedBox(height: 16),

            appTextField(
              focusNode: roomFocusNode,
              onFieldSubmitted: (value) {
                FocusScope.of(context).requestFocus(categoryFocusNode);
              },
              validator: (value) =>
                  Validators.validateValue(value, "please enter location"),
              label: ' location',
              hint: 'enter location',
              controller: _locationController,
              context: context,
            ),
            const SizedBox(height: 16),
            BlocBuilder<DeviceCubit, DeviceState>(
              builder: (context, state) {
                final cubit = context.read<DeviceCubit>();

                final Map<String, String> categories = {
                  for (var c in state.categories) c.name: c.id,
                };

                return LabeledDropdownField(
                  focusNode: categoryFocusNode,
                  label: 'Select Category',
                  hint: 'Category',
                  items: categories.keys.toList(),
                  value: state.selectedCategoryName,
                  onChanged: (selectedName) {
                    final id = categories[selectedName];
                    if (id != null) {
                      cubit.selectCategory(id, selectedName!);
                      FocusScope.of(context).requestFocus(maxPowerFocusNode);
                    }
                  },
                  validator: (value) =>
                      Validators.validateValue(value, "please select category"),
                  dropdownColor: darkFill,
                  textStyle: TextStyle(color: textColor),
                );
              },
            ),
            const SizedBox(height: 16),
            appTextField(
              focusNode: maxPowerFocusNode,
              onFieldSubmitted: (value) {
                FocusScope.of(context).requestFocus(maxVoltageFocusNode);
              },

              label: "Max Power",
              keyboardType: TextInputType.number,
              hint: "enter max power",
              controller: _maxPowerController,
              validator: (value) => Validators.number(value, "Max power"),
              context: context,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: appTextField(
                    focusNode: maxVoltageFocusNode,
                    onFieldSubmitted: (value) {
                      FocusScope.of(context).requestFocus(minVoltageFocusNode);
                    },
                    context: context,

                    label: 'Max Voltage',
                    keyboardType: TextInputType.number,
                    controller: _maxVoltageController,
                    hint: 'max Voltage',
                    validator: (value) =>
                        Validators.number(value, "enter value"),
                  ),
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: appTextField(
                    focusNode: minVoltageFocusNode,
                    onFieldSubmitted: (value) {
                      FocusScope.of(context).requestFocus(maxCurrentFocusNode);
                    },
                    context: context,
                    label: 'Min Voltage',
                    keyboardType: TextInputType.number,
                    controller: _minVoltageController,
                    hint: 'min voltage',
                    validator: (value) =>
                        Validators.number(value, "enter value"),
                  ),
                ),
              ],
            ),

            const Gap(16),
            Row(
              children: [
                Expanded(
                  child: appTextField(
                    focusNode: maxCurrentFocusNode,
                    onFieldSubmitted: (value) {
                      FocusScope.of(context).requestFocus(minCurrentFocusNode);
                    },
                    context: context,
                    label: 'Max Current',
                    keyboardType: TextInputType.number,
                    controller: _maxCurrentController,
                    hint: 'max current',
                    validator: (value) =>
                        Validators.number(value, "enter value"),
                  ),
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: appTextField(
                    focusNode: minCurrentFocusNode,
                    label: 'Min Current',
                    keyboardType: TextInputType.number,
                    context: context,
                    controller: _minCurrentController,
                    hint: 'min current',
                    validator: (value) =>
                        Validators.number(value, "enter value"),
                  ),
                ),
              ],
            ),

            SizedBox(height: 40.h),
            BlocBuilder<DeviceCubit, DeviceState>(
              builder: (context, state) {
                return CustomButton(
                  isLoading:
                      state.createDeviceState == RequestState.loading ||
                      state.updateDeviceState == RequestState.loading,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final cubit = context.read<DeviceCubit>();
                      final addDeviceRequest = AddDeviceRequest(
                        name: _deviceNameController.text.trim(),
                        categoryId: state.selectedCategoryId!,
                        location: _locationController.text.trim(),
                        thresholds: Thresholds(
                          maxVoltage: int.parse(
                            _maxVoltageController.text.trim(),
                          ),
                          minVoltage: int.parse(
                            _minVoltageController.text.trim(),
                          ),
                          maxCurrent: int.parse(
                            _maxCurrentController.text.trim(),
                          ),
                          minCurrent: int.parse(
                            _minCurrentController.text.trim(),
                          ),
                          maxPower: int.parse(_maxPowerController.text.trim()),
                        ),
                        description: 'new device',
                      );
                      if (widget.deviceId == null) {
                        if (state.selectedCategoryId != null) {
                            cubit.createDevice(addDeviceRequest).then((_) async {
                             await cubit.getDevices();
                              GoRouter.of(context).push(
                                  AppRouter.kSearchForSensors);
                            });
                          }
                      } else {
                        cubit
                            .updateDevice(widget.deviceId!, addDeviceRequest)
                            .then((_) async {
                             await cubit.getDevices();
                              GoRouter.of(
                                context,
                              ).push(AppRouter.kSearchForSensors);
                            });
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
    );
  }
}

Widget appTextField({
  TextEditingController? controller,
  required String label,
  required String hint,
  required String? Function(String?) validator,
  required BuildContext context,
  FocusNode? focusNode,
  Function(String)? onFieldSubmitted,
  TextInputType? keyboardType,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: AppColors.background2Color,
          fontWeight: FontWeight.w500,
        ),
      ),
      Gap(10.h),
      TextFormField(
        onTapOutside: (event) {
          FocusScope.of(context).unfocus();
        },
        controller: controller,
        focusNode: focusNode,
        onFieldSubmitted: onFieldSubmitted,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: AppColors.labelsColor,
            fontSize: 14,
          ),
        ),
        validator: validator,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    ],
  );
}
