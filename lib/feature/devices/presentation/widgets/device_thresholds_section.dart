import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';
import 'category_drop_down_field.dart';
import 'location_drop_down_field.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_Text_field.dart';
import 'max_min_row.dart';

class DeviceThresholdsSection extends StatelessWidget {
  const DeviceThresholdsSection({
    super.key,
    required this.maxPowerController,
    required this.maxVoltageController,
    required this.minVoltageController,
    required this.maxCurrentController,
    required this.minCurrentController,
    required this.maxPowerFocusNode,
    required this.maxVoltageFocusNode,
    required this.minVoltageFocusNode,
    required this.maxCurrentFocusNode,
    required this.minCurrentFocusNode,
  });
  final TextEditingController maxPowerController;
  final TextEditingController maxVoltageController;
  final TextEditingController minVoltageController;
  final TextEditingController maxCurrentController;
  final TextEditingController minCurrentController;
  final FocusNode maxPowerFocusNode;
  final FocusNode maxVoltageFocusNode;
  final FocusNode minVoltageFocusNode;
  final FocusNode maxCurrentFocusNode;
  final FocusNode minCurrentFocusNode;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Gap(16),
        AppTextField(
          label: "Max Power",
          hint: "Enter max power",
          keyboardType: TextInputType.number,
          controller: maxPowerController,
          focusNode: maxPowerFocusNode,
          textInputAction: TextInputAction.next,
          onFieldSubmitted: (_) {
            FocusScope.of(context).requestFocus(maxVoltageFocusNode);
          },
          validator: (value) => Validators.validateRequired(value, "max power"),
        ),
        const SizedBox(height: 16),
        MaxMinRow(
          maxController: maxVoltageController,
          minController: minVoltageController,
          maxFocusNode: maxVoltageFocusNode,
          minFocusNode: minVoltageFocusNode,
          maxLabel: 'Max Voltage',
          minLabel: 'Min Voltage',
          maxHint: "Enter max voltage",
          minHint: "Enter min voltage",
        ),
        const SizedBox(height: 16),
        MaxMinRow(
          maxController: maxCurrentController,
          minController: minCurrentController,
          maxFocusNode: maxCurrentFocusNode,
          minFocusNode: minCurrentFocusNode,
          maxLabel: 'Max Current',
          minLabel: 'Min Current',
          maxHint: "Enter max current",
          minHint: "Enter min current",
          isLast: true,
        ),
        const SizedBox(height: 16),
        const LocationDropDownField(),
        const SizedBox(height: 16),
        const CategoryDropDownField(),
      ],
    );
  }
}

