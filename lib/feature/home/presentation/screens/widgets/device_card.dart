import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'device_card_icons.dart';
import 'device_card_text.dart';
import 'switch_toggle.dart';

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
    final green = AppColors.secondaryColorLight;

    return InkWell(
      onTap: widget.onTap,
      child: Container(
       // width: 280.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.kColor, AppColors.backGroundColor],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DeviceCardIcons(
                leftIcon: widget.leftIcon,
                rightIcon: widget.rightIcon,
                isOn: isOn,
                activeColor: green,
              ),
              //const SizedBox(height: 20),
              DeviceCardText(
                title: widget.title,
                consumption: widget.consumption,
                location: widget.location,
                isOn: isOn,
                activeColor: green,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 6.0),
                child: Divider(color: Colors.white, thickness: 1.5),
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
    );
  }
}
