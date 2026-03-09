import 'package:ecoshid/core/utils/validators.dart';
import 'package:ecoshid/core/widgets/app_Text_field.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/custom_snackbar.dart';

class AddLocationsBody extends StatefulWidget {
  const AddLocationsBody({super.key});

  @override
  State<AddLocationsBody> createState() => _AddLocationsBodyState();
}

class _AddLocationsBodyState extends State<AddLocationsBody> {
  final TextEditingController locationController = TextEditingController();

  void _handleSubmit(String locationName) {
    if (locationName.isEmpty) {
      CustomSnackbar.showError(context, 'Please add location name');
      return;
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 60.h),
              child: Column(
                children: [
                  const CustomAppBar(label: 'Add Locations'),
                  SizedBox(height: 24.h),

                  AppTextField(
                    controller: locationController,
                    label: 'Location Name',
                    hint: 'Enter location name',
                    validator: Validators.title,
                  ),
                  SizedBox(height: 32.h),

                  CustomButton(
                    child: Text(
                      'Submit',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    onPressed: () {
                      _handleSubmit(locationController.text);
                    },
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
