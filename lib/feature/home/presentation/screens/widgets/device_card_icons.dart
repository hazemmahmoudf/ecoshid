  import 'package:flutter/material.dart';
  import 'package:flutter_screenutil/flutter_screenutil.dart';
  import '../../../../../core/widgets/icon_widget.dart';

  class DeviceCardIcons extends StatelessWidget {
    const DeviceCardIcons({
      super.key,
      required this.leftIcon,
      required this.rightIcon,
      required this.isOn,
      this.isLoading=false,
    });

    final String leftIcon;
    final String rightIcon;
    final bool isOn;
    final bool isLoading;


    @override
    Widget build(BuildContext context) {
      return Row(
        children: [
          IconWidget(
            isLoading: isLoading,
            icon: leftIcon,
            borderRadius: 25,
            width: 25.w,
            height: 25.h,
            isActive :isOn,
          ),
          const Spacer(),
          IconWidget(
            isLoading: isLoading,
            icon: rightIcon,
            borderRadius: 25,
            width: 25.w,
            height: 25.h,
             isActive :isOn,
          ),
        ],
      );
    }
  }
