// ignore_for_file: deprecated_member_use

import 'package:ecoshid/core/constants/app_images.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ConnectingBody extends StatelessWidget {
  const ConnectingBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 24,right: 16,left: 16),
            child: Column(
              children: [
                const CustomAppBar(label: 'Connecting'),
                SizedBox(height: 170.h),
                //will add loading animation here
                Image.asset(AppImages.connecting),
                // SvgPicture.asset(
                //   AppIcons.wifi,
                //   width: 160.w,
                //   height: 160.h,
                //   color: Colors.blue,
                // ),
                SizedBox(height: 16.h),
                Text(
                  'Please wait while we connect your device',
                  style: Theme.of(context).textTheme.labelMedium!.copyWith(
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
