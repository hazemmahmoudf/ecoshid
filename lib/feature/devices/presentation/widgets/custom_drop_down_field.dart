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
  final void Function(String?)? onSaved;
  final FocusNode? focusNode;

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
    this.onSaved, this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: DropdownButtonFormField<String>(
        isExpanded: true,
        initialValue: value,
        focusNode: focusNode,
        items: items
            .map(
              (item) => DropdownMenuItem<String>(
            value: item,
            // inside the dropdown menu (with Divider)
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(item, style: textStyle),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  child: Divider(
                    color: Colors.white70,
                    height: 1,
                    thickness: 0.5,
                  ),
                ),
              ],
            ),
          ),
        )
            .toList(),
        //inside the field when not expanded
        onSaved: onSaved,
        selectedItemBuilder: (context) {
          return items.map((item) {
            return Align(
              alignment: Alignment.centerLeft,
              child: Text(item, style: textStyle),
            );
          }).toList();
        },
        onChanged: onChanged,
        validator: validator,
        dropdownColor: dropdownColor,
        icon:
        icon ??
            const Icon(Icons.keyboard_arrow_down, color: Colors.white70),
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: theme.inputDecorationTheme.fillColor,
          contentPadding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 12.w),
          border: theme.inputDecorationTheme.border,
          enabledBorder: theme.inputDecorationTheme.enabledBorder,
          focusedBorder: theme.inputDecorationTheme.focusedBorder,
          errorBorder: theme.inputDecorationTheme.errorBorder,
          focusedErrorBorder: theme.inputDecorationTheme.focusedErrorBorder,
          hintStyle: theme.inputDecorationTheme.hintStyle,
        ),
        style: textStyle ?? theme.textTheme.bodySmall,
        menuMaxHeight: 300,
      ),
    );
  }
}
