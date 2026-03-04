import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../core/constants/app_colors.dart';

class CustomDropdownField extends StatefulWidget {
  final String hint;
  final List<String> items;
  final String? value;
  final Function(String?)? onChanged;
  final String? Function(String?)? validator;
  final Color dropdownColor;
  final Widget? icon;
  final TextStyle? textStyle;
  final void Function(String?)? onSaved;
  final FocusNode? focusNode;
  final String label;

  const CustomDropdownField({
    super.key,
    required this.hint,
    required this.items,
    required this.dropdownColor,
    this.value,
    this.onChanged,
    this.validator,
    this.icon,
    this.textStyle,
    this.onSaved,
    this.focusNode,
    required this.label,
  });

  @override
  State<CustomDropdownField> createState() => _CustomDropdownFieldState();
}

class _CustomDropdownFieldState extends State<CustomDropdownField> {
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    if (widget.focusNode == null) _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: AppColors.primaryTextColor,
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Gap(8.h),
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: _focusNode.hasFocus
                ? [
              BoxShadow(
                color: AppColors.primaryColor.withValues(alpha: 0.3),
                blurRadius: 6,
                spreadRadius: 1,
              ),
            ]
                : [],
          ),
          child: DropdownButtonFormField<String>(
            isExpanded: true,
            focusNode: _focusNode,
            value: widget.value,
            items: widget.items
                .map(
                  (item) => DropdownMenuItem<String>(
                value: item,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(item, style: widget.textStyle),
                ),
              ),
            )
                .toList(),
            onChanged: widget.onChanged,
            validator: widget.validator,
            onSaved: widget.onSaved,
            dropdownColor: widget.dropdownColor,
            icon: widget.icon ?? const Icon(Icons.keyboard_arrow_down, color: Colors.white70),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              errorStyle: TextStyle(
                fontSize: 12.sp,
                color: AppColors.errorColor,
              ),
              contentPadding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 12.w),
              hintText: widget.hint,
              filled: true,
              fillColor: widget.dropdownColor,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(color: AppColors.secondaryTextColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(color: AppColors.primaryColor),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(color: AppColors.errorColor),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(color: AppColors.errorColor),
              ),
              hintStyle: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.primaryTextColor.withValues(alpha: 0.7),
                fontSize: 14.sp,
              ),
            ),
            style: widget.textStyle ?? theme.textTheme.bodySmall?.copyWith(color: AppColors.primaryTextColor),
            menuMaxHeight: 300,
          ),
        ),
      ],
    );
  }
}