import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/feature/all_devices/presentation/screens/widgets/custom_app_bar.dart';
import 'package:ecoshid/feature/home/presentation/screens/widgets/custom_buttom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'card_details.dart';
import 'tips_widget.dart';
import 'usage_summary.dart';

class DeviceDetailsBody extends StatefulWidget {
  const DeviceDetailsBody({super.key});

  @override
  State<DeviceDetailsBody> createState() => _DeviceDetailsBodyState();
}

class _DeviceDetailsBodyState extends State<DeviceDetailsBody> {
  bool isActive = true;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(label: 'Smart Light'),
        SizedBox(height: 32.h),
        CardDetails(isActive: isActive),
        SizedBox(height: 24.h),
        UsageSummary(),
        TipsWidget(),
        SizedBox(height: 6.h),
        CustomButton(
          isActive: isActive,
          onPressed: () {
            setState(() {
              isActive = !isActive;
            });
          },
          borderRadius: 32,
          child: SvgPicture.asset(AppIcons.off2),
        ),
        SizedBox(height: 60.h),
      ],
    );
  }
}
