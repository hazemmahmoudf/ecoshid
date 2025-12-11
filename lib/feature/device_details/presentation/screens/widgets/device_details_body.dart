import 'package:ecoshid/feature/all_devices/presentation/screens/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'card_details.dart';
import 'usage_summary.dart';

class DeviceDetailsBody extends StatelessWidget {
  const DeviceDetailsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(label: 'Smart Light'),
        SizedBox(height: 32.h),
        CardDetails(),
        SizedBox(height: 24.h),
        UsageSummary(),
      ],
    );
  }
}

