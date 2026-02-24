import 'package:ecoshid/core/helper/functions/handel_device_submit.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/feature/devices/presentation/widgets/device_form.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';

class AddNewDeviceBody extends StatelessWidget {

  const AddNewDeviceBody({super.key, this.id});
  final String? id;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: ValueKey(id ?? 'new'),
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 24, right: 16, left: 16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  CustomAppBar(label:(id != null)?"Update Device": 'Add New Device'),
                  SizedBox(height: 46.h),
                  DeviceForm(
                    deviceId:id
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
