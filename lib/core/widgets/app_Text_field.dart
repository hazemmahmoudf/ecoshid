// ignore_for_file: file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../constants/app_colors.dart';

class AppTextField extends StatefulWidget {
  final String label;
  final String? hint;
  final TextEditingController? controller;
  final bool isPassword;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final Color fillColor;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final void Function(String)? onFieldSubmitted;
  final bool showErrors;
  final bool? readOnly;
  final void Function()? onTap;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLines;
  final int? maxLength;
  final bool showCounter;

  const AppTextField({
    super.key,
    required this.label,
    this.hint,
    this.controller,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onChanged,
    this.fillColor = AppColors.backGroundColor,
    this.focusNode,
    this.textInputAction,
    this.onFieldSubmitted,
    this.showErrors = false,
    this.readOnly,
    this.onTap,
    this.maxLines = 1,
    this.maxLength,
    this.showCounter = false,
    this.inputFormatters,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool hidePassword;
  late FocusNode _focusNode;
  final GlobalKey<FormFieldState> _fieldKey = GlobalKey<FormFieldState>();
  String? _errorText;

  @override
  void initState() {
    super.initState();
    hidePassword = widget.isPassword;
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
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

        Gap(6.h),
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: showGlow
                ? [
                    hasError
                        ? BoxShadow(
                            color: glowColor.withOpacity(0.4),
                            blurRadius: 5,
                            spreadRadius: 0.1,
                            offset: const Offset(0, -2),
                          )
                        : BoxShadow(
                            color: glowColor.withOpacity(0.2),
                            blurRadius: 5,
                            spreadRadius: 2,
                            offset: Offset.zero,
                          ),
                  ]
                : [],
          ),

          child: TextFormField(
            key: _fieldKey,
            focusNode: _focusNode,
            controller: widget.controller,
            obscureText: hidePassword,
            keyboardType: widget.keyboardType,
            textAlignVertical: TextAlignVertical.center,

            scrollPadding: EdgeInsets.only(bottom: 120.h),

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
              widget.onChanged?.call(value);
            },

            textInputAction: widget.textInputAction,
            onFieldSubmitted: widget.onFieldSubmitted,
            readOnly: widget.readOnly ?? false,
            maxLines: widget.isPassword ? 1 : widget.maxLines,
            maxLength: widget.maxLength,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            inputFormatters:
                widget.inputFormatters ??
                ((widget.label == "Full Name" ||
                        widget.label == "Device Name" ||
                        widget.label == "Description" ||
                        widget.label == "Address" ||
                        widget.label == "Location Name" ||
                        widget.label == "Category Name" ||
                        widget.label == "Badge Name" ||
                        widget.label == "Badge Description")
                    ? []
                    : [FilteringTextInputFormatter.deny(RegExp(r'\s'))]),

            onTap: () {
              FocusScope.of(context).unfocus();
              widget.onTap?.call();
            },

            onTapOutside: (_) => FocusScope.of(context).unfocus(),
cursorColor: AppColors.background2Color,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.primaryTextColor, fontSize: 12.sp),
            decoration: InputDecoration(
              filled: true,
              fillColor: widget.fillColor,

              contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: (widget.maxLines ?? 1) > 1 ? 12.h : 8.h),

              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(color: AppColors.secondaryTextColor, width: 1),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.5),
              ),

              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(color: AppColors.errorColor, width: 1.5),
              ),

              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(color: AppColors.errorColor, width: 1.2),
              ),

              errorStyle: const TextStyle(fontSize: 0, height: 0),
              counterText: widget.showCounter && widget.maxLength != null ? null : "",

              suffixIcon: widget.isPassword
                  ? IconButton(
                      icon: Icon(
                        hidePassword ? Icons.visibility_off : Icons.visibility,
                        color: AppColors.primaryTextColor,
                        size: 18.sp,
                      ),
                      onPressed: () {
                        setState(() {
                          hidePassword = !hidePassword;
                        });
                      },
                    )
                  : null,

              hintText: widget.hint,
              hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.labelsColor, fontSize: 13.sp),
            ),
          ),
        ),

        if (hasError)
          Padding(
            padding: EdgeInsets.only(top: 4.h, left: 8.w),
            child: Text(
              _errorText!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.errorColor, fontSize: 11.sp),
            ),
          ),
      ],
    );
  }
}
