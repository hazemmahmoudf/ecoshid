import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';


class ErrorText extends StatelessWidget {
  final String message;
  const ErrorText({
    required this.message,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      message,
      textAlign: TextAlign.center,
      style:Theme.of(context).textTheme.bodyMedium?.copyWith(
        color: AppColors.errorColor
      ),
    );
  }
}
