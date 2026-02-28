import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/widgets/tips_widget.dart';
import 'card_details.dart';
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
    return AppBackground(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 24,right: 16,left: 16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const CustomAppBar(label: 'Device Details'),
                SizedBox(height: 32.h),
                CardDetails(isActive: isActive),
                SizedBox(height: 24.h),
                const UsageSummary(),
                const TipsWidget(),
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
            ),
          ),
        ),
      ),
    );
  }
}
