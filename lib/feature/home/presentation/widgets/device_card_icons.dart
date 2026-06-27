import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/widgets/icon_widget.dart';

class DeviceCardIcons extends StatelessWidget {
  const DeviceCardIcons({
    super.key,
    required this.leftIcon,
    required this.rightIcon,
    required this.isOn,
    this.isLoading = false,
    this.iconName,
  });

  final String leftIcon;
  final String rightIcon;
  final bool isOn;
  final bool isLoading;
  final String? iconName;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconWidget(
          isLoading: isLoading,
          icon: leftIcon,
          borderRadius: 10.r,
          width: 22,
          height: 22,
          isActive: isOn,
          iconName: iconName,
        ),
        IconWidget(
          isLoading: isLoading,
          icon: rightIcon,
          borderRadius: 10.r,
          width: 22,
          height: 22,
          isActive: isOn,
        ),
      ],
    );
  }
}