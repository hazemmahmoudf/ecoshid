import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDropdownField extends StatelessWidget {
  final String hint;
  final List<String> items;
  final String? value;
  final Function(String?)? onChanged;
  final String? Function(String?)? validator;
  final InputDecoration decoration;
  final Color dropdownColor;
  final Widget? icon;
  final TextStyle? textStyle;

  const CustomDropdownField({
    super.key,
    required this.hint,
    required this.items,
    required this.decoration,
    required this.dropdownColor,
    this.value,
    this.onChanged,
    this.validator,
    this.icon,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 6.w),
      child: DropdownButtonFormField<String>(
        isExpanded: true,
        initialValue: value,
        items: items
            .map(
              (item) => DropdownMenuItem<String>(
                value: item,
                child: Text(item, style: textStyle),
              ),
            )
            .toList(),
        onChanged: onChanged,
        validator: validator,
        dropdownColor: dropdownColor,
        icon: icon ?? const Icon(Icons.keyboard_arrow_down, color: Colors.white70),
        decoration: decoration.copyWith(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade700),
          ),
        ),
      ),
    );
  }
}
