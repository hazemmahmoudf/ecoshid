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
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/widgets/custom_snackbar.dart';
import '../../../../core/widgets/file_picker_service.dart';

class EditCategoriesBody extends StatefulWidget {
  const EditCategoriesBody({
    super.key,
    required this.categoryName,
    required this.iconUrl,
  });

  final String categoryName;
  final String iconUrl;

  @override
  State<EditCategoriesBody> createState() => _EditCategoriesBodyState();
}

class _EditCategoriesBodyState extends State<EditCategoriesBody> {

  final TextEditingController categoryController = TextEditingController();

  PlatformFile? selectedIcon;
  final filePicker = FilePickerService();

  @override
  void initState() {
    super.initState();
    categoryController.text = widget.categoryName;
  }

  void _pickIcon() async {
    final icon = await filePicker.pickSvg();

    if (icon != null) {
      setState(() {
        selectedIcon = icon;
      });
    }
  }

  void _handleUpdate() {

    if (categoryController.text.isEmpty) {
      CustomSnackbar.showError(context, 'Please enter category name');
      return;
    }

    /// هنا نجهز البيانات للإرسال
    final Map<String, dynamic> updatedData = {};

    if (categoryController.text != widget.categoryName) {
      updatedData['name'] = categoryController.text;
    }

    if (selectedIcon != null) {
      updatedData['icon'] = selectedIcon!.path;
    }

    if (updatedData.isEmpty) {
      CustomSnackbar.showInfo(context, 'No changes detected');
      return;
    }

    /// هنا يتم إرسال البيانات للباك
    /// context.read<CategoryCubit>().updateCategory(id, updatedData);

    CustomSnackbar.showSuccess(context, 'Category updated successfully');
  }

  @override
  void dispose() {
    categoryController.dispose();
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

                  const CustomAppBar(label: 'Edit Category'),

                  SizedBox(height: 24.h),

                  /// Category Name
                  AppTextField(
                    controller: categoryController,
                    label: 'Category Name',
                    hint: 'Enter category name',
                    validator: Validators.title,
                  ),

                  SizedBox(height: 16.h),

                  /// Icon Section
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
                              if (selectedIcon != null)
                                SvgPicture.file(
                                  File(selectedIcon!.path!),
                                  width: 64.w,
                                  height: 64.h,
                                )
                              else
                                SvgPicture.network(
                                  widget.iconUrl,
                                  width: 64.w,
                                  height: 64.h,
                                ),

                              SizedBox(height: 8.h),

                              Text(
                                selectedIcon != null
                                    ? 'New Icon Selected'
                                    : 'Tap to change icon',
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primaryTextColor,
                                ),
                              ),

                              SizedBox(height: 4.h),

                              Text(
                                'SVG icons only',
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

                  /// Update Button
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