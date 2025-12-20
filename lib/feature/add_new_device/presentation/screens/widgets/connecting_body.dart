// ignore_for_file: deprecated_member_use

import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/theme/app_theme.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ConnectingBody extends StatelessWidget {
  const ConnectingBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(label: 'Connecting'),
        SizedBox(height: 170.h),
        //will add loading animation here
        SvgPicture.asset(
          AppIcons.wifi,
          width: 160.w,
          height: 160.h,
          color: Colors.blue,
        ),
        SizedBox(height: 16.h),
        Text(
          'Please wait while we connect your device',
          style: AppTheme.darkTheme.textTheme.labelMedium!.copyWith(
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}
