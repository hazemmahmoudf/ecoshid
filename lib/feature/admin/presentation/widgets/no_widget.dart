import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoWidget extends StatelessWidget {
  final String text;
  final String secondryText;
  const NoWidget({super.key, required this.text, required this.secondryText});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          SizedBox(height: 40.h),
          Image.asset(
            'assets/images/home_no_device.png',
            height: 300.h,
            width: 300.w,
          ),
          SizedBox(height: 24.h),
          Text(text, style: Theme.of(context).textTheme.headlineLarge),
          SizedBox(height: 16.h),
          Text(
            'Tap + to add to your first $secondryText',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}
