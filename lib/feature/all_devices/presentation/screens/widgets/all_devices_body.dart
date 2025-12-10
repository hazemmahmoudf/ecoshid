import 'package:ecoshid/feature/all_devices/presentation/screens/widgets/pill_select_table.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'all_devices_app_bar.dart';

class AllDevicesBody extends StatelessWidget {
  const AllDevicesBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AllDevicesAppBar(),
        SizedBox(height: 60.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PillSelectable(label: 'Location', selected: true,),
            SizedBox(width: 16.w),
            PillSelectable(label: 'Category', selected: false),
          ],
        ),
        SizedBox(height: 30.h),
      ],
    );
  }
}

