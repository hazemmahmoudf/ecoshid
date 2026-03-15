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
    final bool hasError = _fieldKey.currentState?.hasError ?? false;
    final bool showGlow = isFocused && !hasError;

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
        Gap(8.h),

        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: showGlow
                ? [
                    BoxShadow(
                      color: AppColors.primaryColor.withOpacity(0.3),
                      blurRadius: 6,
                      spreadRadius: 1,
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
            validator: widget.validator,
            onChanged: widget.onChanged,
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

              errorStyle: TextStyle(
                fontSize: 12.sp,
                color: AppColors.errorColor,
              ),

              counterText: widget.showCounter && widget.maxLength != null
                  ? null
                  : "",

              counterStyle: TextStyle(
                fontSize: 12.sp,
                color: AppColors.primaryTextColor.withOpacity(0.6),
              ),

              suffixIcon: widget.isPassword
                  ? IconButton(
                      icon: Icon(
                        hidePassword ? Icons.visibility_off : Icons.visibility,
                        color: (widget.showErrors && hasError)
                            ? AppColors.errorColor
                            : AppColors.primaryTextColor,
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
                color: AppColors.primaryTextColor.withOpacity(0.7),
                fontSize: 14.sp,
              ),

              contentPadding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 14.h,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
