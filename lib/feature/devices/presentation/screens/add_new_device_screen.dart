import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/feature/devices/presentation/widgets/device_form.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../data/models/device_model.dart';
import '../../logic/category/category_cubit.dart';
import '../../logic/device/device_cubit.dart';
import '../../logic/location/location_cubit.dart';

class AddNewDeviceScreen extends StatelessWidget {
  const AddNewDeviceScreen({super.key, this.id, this.device});

  final String? id;
  final DeviceModel? device;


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
                  CustomAppBar(
                    label: (id != null) ? "Update Device" : 'Add New Device',
                  ),
                  SizedBox(height: 46.h),
                  DeviceForm(deviceId: id,device: device,),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
