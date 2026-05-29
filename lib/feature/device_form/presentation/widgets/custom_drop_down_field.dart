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
  late FocusNode _focusNode;
  final GlobalKey<FormFieldState> _fieldKey = GlobalKey<FormFieldState>();
  String? _errorText;

  @override
  void initState() {
    super.initState();
    selectedValue = ValueNotifier<T?>(widget.value);
    _focusNode = FocusNode();
    _focusNode.addListener(() => setState(() {}));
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
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isFocused = _focusNode.hasFocus;
    final bool hasError = _errorText != null;
    final bool showGlow = isFocused || hasError;
    final Color glowColor = hasError ? AppColors.errorColor : AppColors.primaryColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.primaryTextColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        Gap(5.h),
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: showGlow
                ? [
                    hasError
                        ? BoxShadow(
                            color: glowColor.withValues(alpha: 0.4),
                            blurRadius: 5,
                            spreadRadius: 0.1,
                            offset: const Offset(0, -2),
                          )
                        : BoxShadow(
                            color: glowColor.withValues(alpha: 0.2),
                            blurRadius: 5,
                            spreadRadius: 2,
                            offset: Offset.zero,
                          ),
                  ]
                : [],
          ),
          child: DropdownButtonFormField2<T>(
            key: _fieldKey,
            focusNode: _focusNode,
            isExpanded: true,
            isDense: true,
            hint: Text(
              widget.hint ?? "",
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(
                color: AppColors.labelsColor,
              ),),

            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.backGroundColor,
              contentPadding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 4.h),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(color: AppColors.secondaryTextColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.2),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(color: AppColors.errorColor),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(color: AppColors.errorColor, width: 1.2),
              ),
              errorStyle: const TextStyle(fontSize: 0, height: 0),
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
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: AppColors.primaryTextColor),
                    ),
                  ),
                )
                .toList(),
            valueListenable: selectedValue,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (value) {
              final result = widget.validator?.call(value);
              if (_errorText != result) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) {
                    setState(() {
                      _errorText = result;
                    });
                  }
                });
              }
              return result;
            },
            onChanged: (value) {
              _fieldKey.currentState?.validate();
              if (widget.onChanged != null) widget.onChanged!(value);
            },
            dropdownSeparator: DropdownSeparator(
              height: 1.h,
              child: Divider(
                height: 1.h,
                thickness: 1.h,
                color: AppColors.borderLineColor.withValues(alpha: 0.5),
                indent: 10.w,
                endIndent: 10.w,
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          child: SizedBox(
            width: double.infinity,
            child: (hasError && _errorText != null)
                ? Padding(
                    padding: EdgeInsets.only(top: 1.h, left: 8.w),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            _errorText!,
                            style: TextStyle(
                              fontSize:10.sp,
                              color: AppColors.errorColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ),
      ],
    );
  }
}
