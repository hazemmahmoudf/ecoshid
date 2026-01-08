import 'package:ecoshid/core/helper/functions/handel_device_submit.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/feature/add_new_device/presentation/screens/widgets/device_form.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_buttom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../core/utils/navigator_extentions.dart';

class AddNewDeviceBody extends StatelessWidget {
  final GlobalKey<FormState> _deviceFormKey = GlobalKey<FormState>();

  AddNewDeviceBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 24,right: 16,left: 16),
            child: Column(
              children: [
                const CustomAppBar(label: 'Add New Device'),
                SizedBox(height: 46.h),
                DeviceForm(
                  formKey: _deviceFormKey,
                  onSubmit: (deviceName, room, category) {
                    handleDeviceSubmit(deviceName, room, category, context);
                  },
                ),
                SizedBox(height: 40.h),
                CustomButton(
                  onPressed: () {
                    //final formState = _deviceFormKey.currentState;
                    // if (formState != null && formState.validate()) {
                    //   formState.save();
                    //   context.pushNamed(
                    //   AppRoutes.searchForSensors,
                    // );
                    // }
                      context.pushNamed(
                        AppRoutes.searchForSensors,
                      );
                  },
                  child: Text(
                    'Continue',
                    style: Theme.of(context).textTheme.labelLarge,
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
