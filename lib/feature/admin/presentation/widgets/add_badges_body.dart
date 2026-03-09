// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/utils/validators.dart';
import 'package:ecoshid/core/widgets/app_Text_field.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/widgets/custom_snackbar.dart';
import '../../../../core/widgets/file_picker_service.dart';

class AddBadgesBody extends StatefulWidget {
  const AddBadgesBody({super.key});

  @override
  State<AddBadgesBody> createState() => _AddBadgesBodyState();
}

class _AddBadgesBodyState extends State<AddBadgesBody> {
  final TextEditingController badgeController = TextEditingController();

  PlatformFile? selectedIcon;
  final filePicker = FilePickerService();

  void _pickIcon() async {
    final icon = await filePicker.pickSvg();

    if (icon != null) {
      setState(() {
        selectedIcon = icon;
      });
    }
  }

  void _handleSubmit(String badgeName) {
    if (badgeName.isEmpty) {
      CustomSnackbar.showError(context, 'Please add badge name');
      return;
    }

    if (selectedIcon == null) {
      CustomSnackbar.showError(context, 'Please upload a badge icon');
      return;
    }

    // TODO: send create badge request to backend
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
                  const CustomAppBar(label: 'Add Badges'),
                  SizedBox(height: 24.h),

                  // Text Field
                  AppTextField(
                    controller: badgeController,
                    label: 'Badge Name',
                    hint: 'Enter badge name',
                    validator: Validators.title,
                  ),
                  SizedBox(height: 16.h),

                  // Icon Upload Section
                  Stack(
                    children: [
                      GestureDetector(
                        onTap: _pickIcon,
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 32.h),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.kColor,
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(
                              color: AppColors.primaryColor.withOpacity(0.3),
                              width: 2,
                            ),
                          ),
                          child: Column(
                            children: [
                              selectedIcon != null
                                  ? SvgPicture.file(
                                      File(selectedIcon!.path!),
                                      width: 64.w,
                                      height: 64.h,
                                    )
                                  : Icon(
                                      Icons.add_photo_alternate,
                                      size: 64.sp,
                                      color: AppColors.background2Color,
                                    ),
                              SizedBox(height: 8.h),
                              Text(
                                selectedIcon != null
                                    ? 'Icon Selected'
                                    : 'Upload Badge Icon',
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primaryTextColor,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                'Tap to select SVG icon',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (selectedIcon != null)
                        Positioned(
                          top: 10,
                          right: 10,
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedIcon = null;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.all(5),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.close,
                                size: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 32.h),

                  // Submit Button
                  CustomButton(
                    child: Text(
                      'Submit',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    onPressed: () {
                      _handleSubmit(badgeController.text);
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
