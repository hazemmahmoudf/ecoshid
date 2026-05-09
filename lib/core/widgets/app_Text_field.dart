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
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.primaryTextColor,
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Gap(4.h), // Reduced from 8.h

        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: showGlow
                ? [
                    BoxShadow(
                      color: glowColor.withOpacity(0.3),
                      blurRadius: 12,
                      spreadRadius: 2.5,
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
              if (widget.onChanged != null) widget.onChanged!(value);
            },
            textInputAction: widget.textInputAction,
            onFieldSubmitted: widget.onFieldSubmitted,
            readOnly: widget.readOnly ?? false,
            maxLines: widget.isPassword ? 1 : widget.maxLines,
            maxLength: widget.maxLength,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            inputFormatters:
                widget.inputFormatters ??
                    ((widget.label == "Full Name" || widget.label == "Device Name" ||widget.label == "Description" || widget.label == "Address" || widget.label == "Location Name" || widget.label == "Category Name" || widget.label == "Badge Name" || widget.label == "Badge Description")
                        ? []
                    : [FilteringTextInputFormatter.deny(RegExp(r'\s'))]),
            onTap: () {
              if (widget.onTap != null) {
                FocusScope.of(context).unfocus();
                widget.onTap!();
              }
            },
            onTapOutside: (_) => FocusScope.of(context).unfocus(),
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppColors.primaryTextColor),
            decoration: InputDecoration(
              filled: true,
              fillColor: widget.fillColor,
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
              counterText: widget.showCounter && widget.maxLength != null ? null : "",

              suffixIcon: widget.isPassword
                  ? IconButton(
                      icon: Icon(
                        hidePassword ? Icons.visibility_off : Icons.visibility,
                        color: AppColors.primaryTextColor,
                      ),
                      onPressed: () {
                        setState(() {
                          hidePassword = !hidePassword;
                        });
                      },
                    )
                  : null,

              hintText: widget.hint,
              hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.primaryTextColor.withOpacity(0.5),
                fontSize: 14.sp,
              ),

              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 14.h,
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
                    padding: EdgeInsets.only(top: 4.h, left: 8.w),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            _errorText!,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppColors.errorColor,
                              fontWeight: FontWeight.w500,
                              height: 1.2,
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
