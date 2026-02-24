import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import 'custom_drop_down_field.dart';

class LabeledDropdownField extends StatelessWidget {
  final String label;
  final String hint;
  final List<String> items;
  final String? value;
  final Function(String?)? onChanged;
  final String? Function(String?)? validator;
  final Color dropdownColor;
  final TextStyle? textStyle;
  final void Function(String?)? onSaved;
  final FocusNode? focusNode;


  const LabeledDropdownField({
    super.key,
    required this.label,
    required this.hint,
    required this.items,
    required this.value,
    required this.onChanged,
    required this.validator,
    required this.dropdownColor,
    this.textStyle, this.onSaved,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: AppColors.primaryTextColor),),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },

          child: CustomDropdownField(
            focusNode: focusNode,
            onSaved: onSaved,
            hint: hint,
            items: items,
            value: value,
            onChanged: onChanged,
            validator: validator,
            textStyle: textStyle,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: AppColors.labelsColor, fontSize: 11.sp),
              fillColor: AppColors.background2Color,
              filled: true,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade700),
              ),
            ),
            dropdownColor: dropdownColor,
          ),
        ),
      ],
    );
  }
}
