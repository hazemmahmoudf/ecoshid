import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import 'device_card_icons.dart';
import 'device_card_text.dart';
import '../../../../../core/widgets/toggle_switch.dart';

class DeviceCard extends StatefulWidget {
  const DeviceCard({
    super.key,
    required this.title,
    required this.consumption,
    required this.location,
    required this.leftIcon,
    required this.rightIcon,
    this.isOn = false,
    this.onTap,
  });

  final String title;
  final String consumption;
  final String location;
  final String leftIcon;
  final String rightIcon;
  final bool isOn;
  final VoidCallback? onTap;

  @override
  State<DeviceCard> createState() => _DeviceCardState();
}

class _DeviceCardState extends State<DeviceCard> {
  late bool isOn;

  @override
  void initState() {
    super.initState();
    isOn = widget.isOn;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return InkWell(
          onTap: widget.onTap,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.kColor, AppColors.backGroundColor],
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(12.w),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: constraints.maxWidth,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DeviceCardIcons(
                      leftIcon: widget.leftIcon,
                      rightIcon: widget.rightIcon,
                      isOn: isOn,
                    ),
                    SizedBox(height: 12.h),
                    Flexible(
                      child: DeviceCardText(
                        title: widget.title,
                        consumption: widget.consumption,
                        location: widget.location,
                        isOn: isOn,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 6.h),
                      child: const Divider(color: Colors.white, thickness: 1.5),
                    ),
                    ToggleSwitch(
                      isOn: isOn,
                      onChanged: (value) {
                        setState(() {
                          isOn = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}