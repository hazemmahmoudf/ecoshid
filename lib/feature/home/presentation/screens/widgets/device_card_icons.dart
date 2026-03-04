  import 'package:flutter/material.dart';
  import 'package:flutter_screenutil/flutter_screenutil.dart';
  import '../../../../../core/widgets/icon_widget.dart';

  class DeviceCardIcons extends StatelessWidget {
    const DeviceCardIcons({
      super.key,
      required this.leftIcon,
      required this.rightIcon,
      required this.isOn,
    });

    final String leftIcon;
    final String rightIcon;
    final bool isOn;

    @override
    Widget build(BuildContext context) {
      return Row(
        children: [
          IconWidget(
            icon: leftIcon,
            borderRadius: 30,
            width: 32.w,
            height: 32.h,
            isActive :isOn,
          ),
          const Spacer(),
          IconWidget(
            icon: rightIcon,
            borderRadius: 30,
            width: 32.w,
            height: 32.h,
             isActive :isOn,
          ),
        ],
      );
    }
  }
