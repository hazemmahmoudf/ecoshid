import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../../../core/shared/models/device_model.dart';
import '../../../admin/logic/categories_cubit/categories_cubit.dart';
import '../../../admin/logic/locations_cubit/locations_cubit.dart';
import '../../../all_devices/logic/all_devices/all_devices_cubit.dart';
import '../../logic/device_form/device_form_cubit.dart';
import '../widgets/device_form.dart';

class AddNewDeviceScreen extends StatelessWidget {
  const AddNewDeviceScreen({
    super.key,
    this.id,
    this.device,
  });

  final String? id;
  final DeviceModel? device;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt<CategoriesCubit>()..fetchCategories()),
        BlocProvider.value(value: getIt<LocationsCubit>()..fetchLocations()),
        BlocProvider.value(value: getIt<AllDevicesCubit>()),
        BlocProvider(create: (context) => getIt<DeviceFormCubit>()),
      ],
      child: Scaffold(
        body: AppBackground(
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: CustomAppBar(
                    label: id != null ? "Update Device" : "Add New Device",
                  ),
                ),
                SizedBox(height: 46.h),
                Expanded(
                  child: DeviceForm(
                    deviceId: id,
                    device: device,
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
