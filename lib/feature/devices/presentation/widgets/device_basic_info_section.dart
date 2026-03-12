import 'package:flutter/cupertino.dart';

import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_Text_field.dart';

class DeviceBasicInfoSection extends StatelessWidget {
  const DeviceBasicInfoSection({
    super.key,
    required this.deviceNameController,
    required this.descriptionController,
    required this.nameFocusNode,
    required this.descriptionFocusNode, required this.maxPowerFocusNode,
  });
  final TextEditingController deviceNameController;
  final TextEditingController descriptionController;
  final FocusNode nameFocusNode;
  final FocusNode descriptionFocusNode;
  final FocusNode maxPowerFocusNode;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppTextField(
          label: 'Device Name',
          hint: 'Enter device name',
          controller: deviceNameController,
          focusNode: nameFocusNode,
          textInputAction: TextInputAction.next,
          validator: (value) =>
              Validators.validateRequired(value, "device name"),
          onFieldSubmitted: (_) {
            FocusScope.of(context).requestFocus(descriptionFocusNode);
          },
        ),
        const SizedBox(height: 16),
        AppTextField(
          label: "Description",
          hint: "Enter device description...",
          focusNode: descriptionFocusNode,
          maxLines: 3,
          keyboardType: TextInputType.multiline,
          controller: descriptionController,
          validator: (value) =>
              Validators.validateRequired(value, "description"),
          onFieldSubmitted: (_) {
            FocusScope.of(context).requestFocus(maxPowerFocusNode);
          },
        ),
      ],
    );
  }
}
