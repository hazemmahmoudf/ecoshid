import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

import '../../../../core/constants/app_colors.dart';

class CustomDropdownField<T> extends StatefulWidget {
  final List<T> items;
  final T? value;
  final String label;
  final String? hint;
  final String Function(T) itemLabel;
  final void Function(T?)? onChanged;
  final void Function()? onTap;
  final String? Function(T?)? validator;

  const CustomDropdownField({
    super.key,
    required this.items,
    required this.label,
    required this.itemLabel,
    this.value,
    this.onChanged,
    this.hint,
    this.onTap,
    this.validator,
  });

  @override
  State<CustomDropdownField<T>> createState() => _CustomDropdownFieldState<T>();
}

class _CustomDropdownFieldState<T> extends State<CustomDropdownField<T>> {
  late ValueNotifier<T?> selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue = ValueNotifier<T?>(widget.value);
  }

  @override
  void didUpdateWidget(covariant CustomDropdownField<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      selectedValue.value = widget.value;
    }
  }

  @override
  void dispose() {
    selectedValue.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.primaryTextColor,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
        ),
        Gap(10.h),
        DropdownButtonFormField2<T>(
          isExpanded: true,
          isDense: true,
          hint: Text(
            widget.hint ?? '',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.primaryTextColor.withValues(alpha: 0.7),
                  fontSize: 14.sp,
                ),
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.backGroundColor,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 12.h,
            ),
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
              borderSide: const BorderSide(color:AppColors.errorColor),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppColors.errorColor),
            ),
            errorStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.errorColor,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          iconStyleData: IconStyleData(
            icon: const Icon(Icons.keyboard_arrow_down),
            iconSize: 20.sp,
            iconEnabledColor: AppColors.primaryTextColor,
          ),
          dropdownStyleData: DropdownStyleData(
            maxHeight: 250.h,
            decoration: BoxDecoration(
              color: AppColors.lineColor,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.borderLineColor),
            ),
          ),
          menuItemStyleData: MenuItemStyleData(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
          ),
          items: widget.items
              .map(
                (item) => DropdownItem<T>(
                  value: item,
                  child: Text(
                    widget.itemLabel(item),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.primaryTextColor,
                          fontSize: 14.sp,
                        ),
                  ),
                ),
              )
              .toList(),
          valueListenable: selectedValue, // Use widget.value directly for reactive updates from Bloc
          validator: widget.validator,
          onChanged: (value) {
            if (widget.onChanged != null) widget.onChanged!(value);
          },
          dropdownSeparator: DropdownSeparator(
            height: 1.h,
            child: Divider(
              height: 1.h,
              thickness: 1.h,
              color: AppColors.borderLineColor.withValues(
                alpha: 0.5,
              ),
              indent: 10.w,
              endIndent: 10.w,
            ),
          ),
        ),
      ],
    );
  }
}
