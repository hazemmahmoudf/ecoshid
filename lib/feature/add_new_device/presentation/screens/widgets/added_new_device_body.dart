import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddedDeviceBody extends StatelessWidget {
  const AddedDeviceBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(
            'Device Added Successfully!',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          SizedBox(height: 8.h),
          Text(
            'Your device is now ready to use',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}