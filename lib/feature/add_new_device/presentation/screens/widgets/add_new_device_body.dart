import 'package:ecoshid/feature/add_new_device/presentation/screens/widgets/device_form.dart';
import 'package:ecoshid/feature/all_devices/presentation/screens/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddNewDeviceBody extends StatelessWidget {
  const AddNewDeviceBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: 
    [
      CustomAppBar(label: 'Add New Device'),
      SizedBox(height: 46.h,),
      DeviceForm(),
      ]
      );
  }
}
