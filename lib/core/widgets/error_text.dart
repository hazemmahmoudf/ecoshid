import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
      style: TextStyle(
        color: Colors.red,
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
