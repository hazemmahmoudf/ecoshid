  import 'package:flutter/material.dart';

import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_Text_field.dart';
class MaxMinRow extends StatelessWidget {
  const MaxMinRow({
    super.key,
    required this.maxController,
    required this.minController,
    required this.maxFocusNode,
    required this.minFocusNode,
    required this.maxLabel,
    required this.minLabel,
    required this.maxHint,
    required this.minHint,
    this.isLast = false,
  });

  final TextEditingController maxController;
  final TextEditingController minController;
  final FocusNode maxFocusNode;
  final FocusNode minFocusNode;
  final String maxLabel;
  final String minLabel;
  final String maxHint;
  final String minHint;
  final bool isLast;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AppTextField(
            textInputAction: TextInputAction.next,
            focusNode: maxFocusNode,
            label: maxLabel,
            hint: maxHint,
            keyboardType: TextInputType.number,
            controller: maxController,
            validator: (value) =>
                Validators.validateMaxMin(value, minController.text, true),
          ),
        ),
        const SizedBox(width: 5),
        Expanded(
          child: AppTextField(
            textInputAction: isLast
                ? TextInputAction.done
                : TextInputAction.next,
            focusNode: minFocusNode,
            label: minLabel,
            hint: minHint,
            keyboardType: TextInputType.number,
            controller: minController,
            validator: (value) =>
                Validators.validateMaxMin(value, maxController.text, false),
          ),
        ),
      ],
    );
  }
}
