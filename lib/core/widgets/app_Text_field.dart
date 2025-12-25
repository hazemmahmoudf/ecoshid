// ignore_for_file: file_names

import 'package:flutter/material.dart';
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


  const AppTextField({
    super.key,
    required this.label,
    this.hint,
    this.controller,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onChanged,
    this.fillColor =AppColors.backGroundColor,
    this.focusNode,
    this.textInputAction, this.onFieldSubmitted,

  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool hidePassword = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: AppColors.primaryTextColor),
        ),
        Gap(8.h),
        TextFormField(
          focusNode:widget.focusNode,
          textInputAction:widget.textInputAction,
          onFieldSubmitted: widget.onFieldSubmitted,
          onTapOutside: (_) {
            FocusScope.of(context).unfocus();
          },
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: AppColors.primaryTextColor),
          controller: widget.controller,
          obscureText: hidePassword,
          keyboardType: widget.keyboardType,
          validator: widget.validator,
          onChanged: widget.onChanged,
          decoration: InputDecoration(
            fillColor:widget.fillColor,
            errorStyle: TextStyle(fontSize: 12.sp, color: AppColors.errorColor),
            suffixIcon: (widget.isPassword)
                ? IconButton(
                    icon: Icon(
                      (hidePassword) ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        hidePassword = !hidePassword;
                      });
                    },
                  )
                : null,
            hintText: widget.hint,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 14.h,
            ),
          ),
        ),
      ],
    );
  }
}
