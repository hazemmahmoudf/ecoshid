import 'package:ecoshid/core/utils/validators.dart';
import 'package:ecoshid/core/widgets/app_Text_field.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/custom_snackbar.dart';

class EditLocationsBody extends StatefulWidget {
  const EditLocationsBody({
    super.key,
    required this.locationName,
  });

  final String locationName;

  @override
  State<EditLocationsBody> createState() => _EditLocationsBodyState();
}

class _EditLocationsBodyState extends State<EditLocationsBody> {
  final TextEditingController locationController = TextEditingController();

  @override
  void initState() {
    super.initState();
    locationController.text = widget.locationName;
  }

  void _handleUpdate() {
    if (locationController.text.isEmpty) {
      CustomSnackbar.showError(context, 'Please enter location name');
      return;
    }

    final Map<String, dynamic> updatedData = {};

    if (locationController.text != widget.locationName) {
      updatedData['name'] = locationController.text;
    }

    if (updatedData.isEmpty) {
      CustomSnackbar.showInfo(context, 'No changes detected');
      return;
    }


    CustomSnackbar.showSuccess(context, 'Location updated successfully');
  }

  @override
  void dispose() {
    locationController.dispose();
    super.dispose();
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
                  const CustomAppBar(label: 'Edit Location'),
                  SizedBox(height: 24.h),

                  AppTextField(
                    controller: locationController,
                    label: 'Location Name',
                    hint: 'Enter location name',
                    validator: Validators.title,
                  ),
                  SizedBox(height: 32.h),

                  CustomButton(
                    onPressed: _handleUpdate,
                    child: Text(
                      'Update',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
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
